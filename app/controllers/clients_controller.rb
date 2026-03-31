class ClientsController < InheritedResources::Base

  before_action :find_employee, only: [:edit, :update, :show, :destroy]

  def find_employee
    @client = Client.find(params[:id])
  end

  def new
    @client = Client.new
    clients_load_resource
  end

  def update
    @client.submitted_on = Date.current
    if @client.update_attributes(client_params)
      if params[:clients].present?
        redirect_to client_path(params[:clients])
      else
        redirect_to clients_path
      end
    else
      clients_load_resource
      render :edit
    end
  end

  def index
    clients_load_resource
    @clients = Client.paginate(page: params[:page]).order('created_at desc')
  end

  def create
    @client = Client.new(client_params)
    @client.submitted_on = Date.current
    if @client.save
      redirect_to clients_path
    else
      clients_load_resource
      render :new
    end
  end

  def destroy
    if @client.destroy
      redirect_to clients_path
    end
  end

  def edit
    clients_load_resource
  end

  def show
    clients_load_resource
    @clients = Client.order('created_at DESC')
    plan_type_load_resource
    @plans = @client.plans
    @bei_contacts = @client.bei_contacts
    @tasks = @client.tasks.order('created_at')
  end

  def find_clients_for_export
    clients_load_resource
    name = params[:client_filter][0].downcase
    email = params[:client_filter][1].downcase
    search_text = params[:client_filter][4].downcase
    status = params[:client_filter][2].downcase
    category = params[:client_filter][3].downcase
    status.present? ? status_id = SubCategory.statuses.where("lower(name) LIKE ? ", "%#{status}%")&.pluck(:id) : status_id = []
    status_id = [-1] if status.present? && status_id.blank?
    category.present? ? category_id = SubCategory.categories.where("lower(name) LIKE ? ", "%#{category}%")&.pluck(:id) : category_id = []
    category_id = [-1] if category.present? && category_id.blank?
    @q = Client.ransack(name_cont: name, email_cont: email, search_text_cont: search_text, status_in: status_id, category_in: category_id)
    @clients = @q.result.order('created_at DESC').collect{ |u| {"client_id": u.id, "client_name": u.name, "status_id": u.status, "status": find_status(u.status), "category_id": u.category, "category_name": find_category(u.category),"search_text": u.search_text, "submitted_on": u.submitted_on.strftime("%D"), "email": u.email, "created_at": u.created_at.strftime("%m/%d/%y %I:%M %p"), "updated_at": u.updated_at.strftime("%m/%d/%y %I:%M %p")}}
    respond_to do |format|
      format.html
      format.json { render :json => @clients}
    end
  end

  private

    def client_params
      params.require(:client).permit(:name, :website_url, :status, :category, :search_text, :email)
    end

    def plan_type_load_resource
      @plan_types = SubCategory.plan_types&.sort_by(&:name)
      @admin_types = SubCategory.admin_types&.sort_by(&:name)
      @plan_statuses = SubCategory.plan_status&.sort_by(&:name)
    end

    def clients_load_resource
      @statuses = SubCategory.statuses&.sort_by(&:name)
      @categories = SubCategory.categories&.sort_by(&:name)
    end

    def find_status(subcategory_id)
      @statuses.detect{|status| status.id == subcategory_id.to_i}&.name if subcategory_id.present? && @statuses.present?
    end

    def find_category(subcategory_id)
      @categories.detect{|category| category.id == subcategory_id.to_i}&.name if subcategory_id.present? && @categories.present?
    end

end

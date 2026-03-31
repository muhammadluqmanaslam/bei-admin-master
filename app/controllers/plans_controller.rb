class PlansController < InheritedResources::Base

  before_action :find_plan, only: %i[show edit destroy update]
  before_action :plan_type_load_resource, only: %i[show edit new index]
  before_action :projects_load_resource, only: %i[show]

  def find_plan
    @plan = Plan.find(params[:id])
  end

  def load_client
    @clients = Client.order('name ASC')
  end

  def index
    @plans = Plan.includes(:client).joins(:client).paginate(page: params[:page]).order('plans.created_at DESC')
  end

  def find_plans_for_export
    client_name = params[:plan_filter][0].downcase
    client_name.present? ? client_id = Client.where("lower(name) LIKE ? ", "%#{client_name}%")&.pluck(:id) : client_id = []
    client_id = [-1] if client_id.blank? && client_name.present?
    legal_plan_name = params[:plan_filter][1].downcase
    plan_type = params[:plan_filter][2].downcase
    plan_type.present? ? plan_type_id = SubCategory.plan_types.where("lower(name) LIKE ? ", "%#{plan_type}%")&.pluck(:id) : plan_type_id = []
    plan_type_id = [-1] if plan_type_id.blank? && plan_type.present?
    params[:plan_filter][3].present? ? effective_date_of_service = params[:plan_filter][3].to_s : effective_date_of_service = ""
    params[:plan_filter][4].present? ? plan_end = params[:plan_filter][4].to_s : plan_end = ""
    admin_type = params[:plan_filter][5].downcase
    admin_type.present? ? admin_type_id = SubCategory.admin_types.where("lower(name) LIKE ? ", "%#{admin_type}%")&.pluck(:id) : admin_type_id = []
    admin_type_id = [-1] if admin_type.present? && admin_type_id.blank?
    plans_export(client_id, legal_plan_name, plan_type_id, effective_date_of_service, plan_end, admin_type_id)
  end

  def plans_export(client_id, legal_plan_name, plan_type_id, effective_date_of_service, plan_end, admin_type_id)
    load_client
    plan_type_load_resource
    plan_status = params[:plan_filter][10].downcase
    plan_status.present? ? plan_status_id = SubCategory.plan_status.where("lower(name) LIKE ? ", "%#{plan_status}%")&.pluck(:id) : plan_status_id = []
    plan_status_id = [-1] if plan_status.present? && plan_status_id.blank?
    params[:plan_filter][6].present? ? irs_plan_number = params[:plan_filter][6].to_i : irs_plan_number = params[:plan_filter][6]
    params[:plan_filter][7].present? ? software_plan_id = params[:plan_filter][7].to_i : software_plan_id = params[:plan_filter][7]
    params[:plan_filter][8].present? ? trust_id = params[:plan_filter][8].to_i : trust_id = params[:plan_filter][8]
    investment_provider = params[:plan_filter][9].downcase
    @q = Plan.ransack(client_id_in: client_id, legal_plan_name_cont: legal_plan_name, plan_type_in: plan_type_id, plan_status_in: plan_status_id, irs_plan_number_cont: irs_plan_number,investment_provider_cont: investment_provider, irs_plan_number_cont: irs_plan_number, software_plan_id_cont: software_plan_id, trust_id_cont: trust_id, effective_date_of_service_cont: effective_date_of_service, plan_end_cont: plan_end, admin_type_in: admin_type_id)
    @plans = @q.result.order('created_at DESC')&.collect{ |u| {"plan_id": u.id, "client_id": u.client_id, "client_name": find_client(u.client_id), "legal_plan_name": u.legal_plan_name, "plan_type_id": u.plan_type, "plan_type": find_plan_type(u.plan_type), "effective_date_of_service": u.effective_date_of_service&.strftime('%D'), "plan_end": u.plan_end&.strftime('%D'), "admin_type_id": u.admin_type, "admin_type": find_admin_type(u.admin_type), "irs_plan_number": u.irs_plan_number, "software_plan_id": u.software_plan_id, "trust_id": u.trust_id, "investment_provider": u.investment_provider, "plan_status_id": u.plan_status, "plan_status": find_plan_status(u.plan_status), "created_at": u.created_at.strftime("%m/%d/%y %I:%M %p"), "updated_at": u.updated_at.strftime("%m/%d/%y %I:%M %p")}}
    respond_to do |format|
      format.html
      format.json { render :json => @plans}
    end
  end

  def new
    load_client
    @plan = Plan.new
  end

  def create
    @plan = Plan.new(plan_params)
    @plan.client_id = params[:client] if params[:client].present?
    if @plan.save
      if params[:client].present?
        redirect_to client_path([params[:client]])
      else
        redirect_to plans_path
      end
    else
      load_client
      @plan.client_id = params[:client] if params[:client].present?
      plan_type_load_resource
      render :new
    end
  end

  def show
    @projects = @plan.projects
    @project_types = SubCategory.project_types
  end

  def update
    if @plan.update_attributes(plan_params)
      if params[:client].present?
        redirect_to client_path(params[:client])
      elsif params[:plan_id].present?
        redirect_to plan_path(params[:plan_id])
      else
        redirect_to plans_path
      end
    else
      load_client
      plan_type_load_resource
      @plan.client_id = params[:client] if params[:client].present?
      if params[:plan_id].present?
        render :edit,:locals => {plans: params[:plan_id]}
      else
        render :edit
      end
    end
  end

  def destroy
    if @plan.destroy
      if params[:client].present?
        redirect_to client_path(params[:client])
      else
        redirect_to plans_path
      end
    else
      redirect_to plans_path
    end
  end

  def edit
    load_client
  end

  private

    def plan_params
      params.require(:plan).permit(:client_id, :legal_plan_name, :plan_type, :effective_date_of_service, :plan_end, :admin_type, :irs_plan_number, :software_plan_id, :trust_id, :investment_provider, :plan_status)
    end

    def plan_type_load_resource
      @plan_types = SubCategory.plan_types&.sort_by(&:name)
      @admin_types = SubCategory.admin_types&.sort_by(&:name)
      @plan_statuses = SubCategory.plan_status&.sort_by(&:name)
    end

    def find_client(client_id)
      @clients.detect{|client| client.id == client_id.to_i}&.name if client_id.present? && @clients.present?
    end

    def find_plan_type(subcategory_id)
      @plan_types.detect{|plan| plan.id == subcategory_id.to_i }&.name if subcategory_id.present? && @plan_types.present?
    end

    def find_plan_status(subcategory_id)
      @plan_statuses.detect{|plan| plan.id == subcategory_id.to_i }&.name if subcategory_id.present? && @plan_statuses.present?
    end

    def find_admin_type(subcategory_id)
      @admin_types.detect{|plan| plan.id == subcategory_id.to_i}&.name if subcategory_id.present? && @admin_types.present?
    end

end

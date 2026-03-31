class BeiContactsController < InheritedResources::Base

  before_action :find_contact,only: [:edit, :update, :show, :destroy]
  before_action :load_resource, only: [:edit, :show, :new, :index, :find_contacts_for_export]

  def find_contact
    @bei_contact = BeiContact.find(params[:id])
  end

  def load_resource
    @professions = SubCategory.professions&.sort_by(&:name)
    @contact_prefixes = SubCategory.contact_prefixes&.sort_by(&:name)
    @contact_suffixes = SubCategory.contact_suffixes&.sort_by(&:name)
    @clients = Client.order('name ASC')
  end

  def show
  end

  def new
    @bei_contact = BeiContact.new
  end

  def edit
  end

  def update
    if @bei_contact.update_attributes(bei_contact_params)
      if params[:show_contact]
        redirect_to bei_contact_path(@bei_contact)
      else
        redirecting_to_new_page
      end
    else
      load_resource
      render :edit
    end
  end

  def index
    @bei_contacts = BeiContact.includes(:client).left_joins(:client).paginate(page: params[:page]).order('bei_contacts.created_at desc')
  end

  def create
    @bei_contact = BeiContact.new(bei_contact_params)
    if @bei_contact.save
      redirecting_to_new_page
    else
      load_resource
      render :new
    end
  end

  def destroy
    if @bei_contact.destroy
      redirecting_to_new_page
    else
      redirect_to bei_contacts_path
    end
  end

  def find_contacts_for_export
    prefix = params[:contact_filter][0].downcase
    prefix.present? ? prefix_id = SubCategory.contact_prefixes.where("lower(name) LIKE ? ", "%#{prefix}%")&.pluck(:id) : prefix_id = []
    prefix_id = [-1] if prefix.present? && prefix_id.blank?
    first_name = params[:contact_filter][1].downcase
    middle_initial = params[:contact_filter][2].downcase
    last_name = params[:contact_filter][3].downcase
    suffix = params[:contact_filter][4].downcase
    suffix.present? ? suffix_id = SubCategory.contact_suffixes.where("lower(name) LIKE ? ", "%#{suffix}%")&.pluck(:id) : suffix_id = []
    suffix_id = [-1] if suffix.present? && suffix_id.blank?
    salutation = params[:contact_filter][5].downcase
    #splitting into two function for best practices
    export_bei_contacts(prefix_id, first_name, middle_initial, last_name, suffix_id, salutation)
  end

  private

    def export_bei_contacts(prefix_id, first_name, middle_initial, last_name, suffix_id, salutation)
      client = params[:contact_filter][6].downcase
      client.present? ? client_id = Client.where("lower(name) LIKE ? ", "%#{client}%")&.pluck(:id) : client_id = []
      client_id = [-1] if client.present? && client_id.blank?
      email = params[:contact_filter][7].downcase
      profession = params[:contact_filter][8].downcase
      profession.present? ? profession_id = SubCategory.professions.where("lower(name) LIKE ? ", "%#{profession}%")&.pluck(:id) : profession_id = []
      profession_id = [-1] if profession.present? && profession_id.blank?
      communication_list = params[:contact_filter][9].downcase
      @q = BeiContact.ransack(prefix_in: prefix_id, first_name_cont: first_name, middle_initial_cont: middle_initial, last_name_cont: last_name, suffix_in: suffix_id, salutation_cont: salutation, client_id_in: client_id, profession_in: profession_id, communication_list_cont: communication_list, email_cont: email)
      @contacts = @q.result.order('created_at DESC').collect{ |u| {"bei_contact_id": u.id, "client_id": u.client_id, "client_name": find_client(u.client_id), "prefix_id": u.prefix, "prefix_name": find_prefix(u.prefix), "first_name": u.first_name, "middle_initial": u.middle_initial, "last_name": u.last_name, "suffix_id": u.suffix, "suffix_name": find_suffix(u.suffix), "salutation": u.salutation, "email": u.email, "profession_id": u.profession, "profession_name": find_profession(u.profession), "communication_list": u.communication_list, "main_contact": u.main_contact, "created_at": u.created_at.strftime("%m/%d/%y %I:%M %p"), "updated_at": u.updated_at.strftime("%m/%d/%y %I:%M %p")}}
      respond_to do |format|
        format.html
        format.json { render :json => @contacts}
      end
    end

    def bei_contact_params
      params.require(:bei_contact).permit(:prefix, :first_name, :middle_initial, :last_name, :suffix, :salutation, :client_id, :email, :profession, :communication_list, :main_contact)
    end

    def redirecting_to_new_page
      if params[:contact].present?
        redirect_to client_path(params[:contact])
      else
        redirect_to bei_contacts_path
      end
    end

    def find_client(client_id)
      @clients.detect{|client| client.id == client_id.to_i}&.name if client_id.present? && @clients.present?
    end

    def find_profession(subcategory_id)
      @professions.detect{|profession| profession.id == subcategory_id.to_i}&.name if subcategory_id.present? && @professions.present?
    end

    def find_prefix(subcategory_id)
      @contact_prefixes.detect{|prefix| prefix.id == subcategory_id.to_i}&.name if subcategory_id.present? && @contact_prefixes.present?
    end

    def find_suffix(subcategory_id)
      @contact_suffixes.detect{|suffix| suffix.id==subcategory_id.to_i}&.name if subcategory_id.present? && @contact_suffixes.present?
    end

end

class TasksController < InheritedResources::Base

	before_action :find_task,only: [:edit, :update]

	def find_task
		@task = Task.find(params[:id])
	end

  def edit
  end

  def update
    if @task.update_attributes(task_params) && params[:client_id].present?
      redirect_to client_path(params[:client_id])
    else
      redirect_to clients_path
    end
  end

  def create_principals(previous_task)
    principals = Principal.where("task_id = ? and active =?",previous_task.id,false)
    principals.each do |principal|
      Principal.create(name: principal.name,title: principal.title,officer: principal.officer,ownership: principal.ownership,task_id: @task.id,user_id: current_user.id)
    end
  end

  def create_families(previous_task)
    families = Family.where("task_id = ? and active = ?",previous_task.id,false)
    families.each do |family|
      Family.create(name: family.name,relationship: family.relationship,related_to: family.related_to,task_id: @task.id,user_id: current_user.id)
    end
  end

  def create_businesses(previous_task)
    businesses = Business.where("task_id = ? and active = ?",previous_task.id,false)
    businesses.each do |business|
      Business.create(name: business.name,ein: business.ein,date_purchased_or_sold: business.date_purchased_or_sold ,address: business.address,city: business.city,state: business.state,zip: business.zip,phone: business.phone,does_company_have_employees: business.does_company_have_employees,qualified_plan_sponsored: business.qualified_plan_sponsored,entity_type: business.entity_type,task_id: @task.id,user_id: current_user.id)
    end
  end

  def create_contact_numbers(previous_task)
    contact_numbers = ContactNumber.where("task_id = ? and active = ?",previous_task.id,false)
    contact_numbers.each do |contact_number|
      ContactNumber.create(number: contact_number.number,contact_type: contact_number.contact_type,task_id: @task.id,user_id: current_user.id)
    end
  end

  def create_address(previous_task)
    addresses = Address.where("task_id = ? and active = ?",previous_task.id,true)
    addresses.each do |address|
      new_address = Address.create(address1: address.address1,address2: address.address2,city: address.city,state: address.state,zip: address.zip,task_id: @task.id,user_id: current_user.id)
      address_mappings = address.address_mappings.where("task_id = ? and active = ?",previous_task.id,true)
      address_mappings.each do |address_mapping|
        AddressMapping.create(address_id: new_address.id,address_type_id: address_mapping.address_type_id,active: address_mapping.active,task_id: @task.id,user_id: current_user.id)
      end
    end
    # address_mappings = AddressMapping.where("task_id = ? and active = ?",previous_task.id,true)
    # address_mappings.each do |address_mapping|
    #   AddressMapping.create(address_id: address_mapping.address_id,address_type_id: address_mapping.address_type_id,active: address_mapping.active,task_id: @task.id,user_id: current_user.id)
    # end
  end

  def start_data_collection_process
    redirect_to generals_path
  end

  def destroy
    task = Task.find(params[:id])
    if task.destroy && params[:client_id].present?
      redirect_to client_path(params[:client_id])
    else
      redirect_to tasks_path
    end
  end

  def close_task
    session[:task_id] = nil
    session[:error] = nil
    redirect_to tasks_path
  end

  def index
    if current_user.client.present?
      current_user.client.tasks.last if current_user.client_id.present? && current_user.client.tasks.count>0
      id = current_user.client if current_user.client.present?
      @active_tasks = Task.where("is_submitted=true and client_id=?",id)
      @inactive_tasks = Task.where("is_submitted=false and client_id=?",id)
    end
  end

  def task_data_show
    @task = Task.find(params[:id])
    load_data_collection_steps_data
    @notes = Note.where("task_id = ?", @task.id).order('created_at')
    @contacts = Contact.where("task_id = ?", @task.id)&.order('created_at')
  end

  def track_history
    if params[:data_collection_task].present?
      @task = Task.find_by(id: params[:data_collection_task])
      if @task.present?
        load_data_collection_steps_data
      else
        validate_task
      end
    else
      validate_task
    end
  end

  def validate_task
    flash[:alert] = "No Task Found"
    @clients = Client.order('created_at')
    render :history_log
  end

  def history_log
    @clients = Client.order('created_at')
  end

  def find_client_tasks
    @tasks = Task.where("client_id = ?", params[:id])
    respond_to do |format|
      format.json{render json: @tasks}
    end

  end

  private

    def load_data_collection_steps_data
      @address_mappings = AddressMapping.joins(:address).includes(:address, :address_type).where("address_mappings.task_id = ?", @task.id).order('addresses.active DESC')
      @contact_numbers = ContactNumber.where("task_id = ? ", @task.id).order('active DESC')
      @companies = Company.where("task_id = ?", @task.id)
      @principals = Principal.where("task_id = ?", @task.id).order('active DESC')
      @families = Family.where("task_id = ?", @task.id).order('active DESC')
      @businesses = Business.where("task_id = ?", @task.id).order('active DESC')
      @plans = QuestionaireAnswer.where("task_id = ? and question_type_id = ?", @task.id, 1).order('question_no')
      @fifty_five_hundreds = QuestionaireAnswer.where("task_id = ? and question_type_id = ?", @task.id, 2).order('question_no')
      @employees = Employee.where("task_id = ? ", @task.id).order('active DESC')
    end

    def task_params
      params.require(:task).permit(:task_name, :is_submitted)
    end

end

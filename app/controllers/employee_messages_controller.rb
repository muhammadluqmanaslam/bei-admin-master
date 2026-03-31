class EmployeeMessagesController < InheritedResources::Base

  before_action :find_employee_message, only: %i[show edit update destroy]
  before_action :find_receivers_resource, only: %i[edit new show index]

  def find_employee_message
    @employee_message = EmployeeMessage.find(params[:id])
  end

  def find_employee_messages_for_task
    @employee_messages = EmployeeMessage.joins(:user, :bei_employee).includes(:user, :bei_employee).where("ref_id = ? and (receiver = ? or sender = ?)",params[:ref_id].to_i,current_user.id,current_user.id).collect{ |u| {"id": u.id,"ref_obj": u.ref_obj,"ref_id": u.ref_id,"message": u.message,"sender": u.user.username,"receiver": u.bei_employee.username,"created_at": u.created_at}}
    render json: @employee_messages
  end

  def find_bei_employees
    @employees = BeiEmployee.order('created_at DESC').collect{|u| {"id": u.id, "username": u.username}}
    render json: @employees
  end

  def find_receivers_resource
    @receivers = BeiEmployee.order('created_at DESC')
  end

  def index
    if (params[:bei_employee].present?)
      employee = BeiEmployee.find(params[:bei_employee])
      employee_messages = EmployeeMessage.where("receiver = ? or sender = ?", employee.id, employee.id).order('created_at DESC')

      render json: employee_messages
    else
      @employee_messages = EmployeeMessage.where("receiver = ? or sender = ?", current_user.id, current_user.id).paginate(page: params[:page]).order('created_at DESC')
    end
    @employees = BeiEmployee.all
  end

  def new
    @employee_message = EmployeeMessage.new
  end

  def create
    @employee_message = EmployeeMessage.new(employee_message_params)
    @employee_message.sender = current_user.id
    if @employee_message.save
      redirect_to employee_messages_path
    else
      find_receivers_resource
      render 'new'
    end
  end

  def edit
  end

  def employee_message_modal
    task = task = ProjectTask.find(params[:ref_id])
    name = task.name
    begin
      project_type = task.project_template.project_type
      project_type = SubCategory.find(project_type).name
      ref_obj = name + " " + project_type
    rescue
      ref_obj = "Project Not Found"
    end
    @employee_message = EmployeeMessage.new(message: params[:message], ref_id: params[:ref_id], sender: current_user.id,receiver: params[:bei_employee])
    @employee_message.ref_obj = ref_obj
    if @employee_message.save
      find_employee_messages_for_task
    end
  end

  def update
    if @employee_message.update_attributes(employee_message_params)
      redirect_to employee_messages_path
    else
      find_receivers_resource
      render 'edit'
    end
  end

  def destroy
    if @employee_message.destroy
      redirect_to employee_messages_path
    else
      redirect_to employee_message(@employee_message)
    end
  end

  private

    def employee_message_params
      params.require(:employee_message).permit(:ref_obj, :ref_id, :message, :sender, :receiver)
    end

end

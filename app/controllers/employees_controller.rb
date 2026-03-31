class EmployeesController < InheritedResources::Base
	before_action :fetch_employee, only: %i[index]
	before_action :stepper, only: %i[index]
  before_action :find_employee , only: [:edit,:update,:destroy, :show]
  before_action :find_task,only: %i[create update save_employee show import_store bulk_delete destroy]

  def find_task
    @task = Task.find(params[:task_id])
  end

  def find_employee
    @employee = Employee.find(params[:id])
  end

  def new
    @employee = Employee.new
  end

  def create
    @employee = Employee.new(employee_params)
    @employee[:task_id] = params[:task_id]
    if @employee.save && params[:task_id].present?
      redirect_to data_show_task_path(params[:task_id])
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @employee.update_attributes(employee_params) && params[:task_id].present?
      redirect_to params[:data_show].present? ? employee_path(@employee, task_id: params[:task_id]): data_show_task_path(params[:task_id])
    else
      render :edit
    end
  end

  def destroy
    if @employee.update_attribute(:active, false) && params[:task_id].present?
      redirect_to data_show_task_path(params[:task_id])
    else
      redirect_to clients_path
    end
  end

  def show
  end

  private

  def employee_params
    params.require(:employee).permit(:first_name, :last_name, :ssn, :gender, :date_of_birth, :original_date_of_hire, :date_of_termination, :date_of_retire, :compensation, :hours, :pre_tax_salary_deferal, :roth_salary_deferal, :employee_match, :company_division, :union_employee, :status, :active)
  end

end

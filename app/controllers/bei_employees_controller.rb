class BeiEmployeesController < InheritedResources::Base

  before_action :find_employee,only: [:edit, :update, :show, :destroy]
  before_action :load_resource,only: [:edit, :show, :index, :new]

  def find_employee
    @bei_employee = BeiEmployee.find(params[:id])
  end

  def load_resource
    @security_roles = SubCategory.security_roles&.sort_by(&:name)
  end

  def edit
  end

  def new
    @bei_employee = BeiEmployee.new
  end

  def update
    if @bei_employee.update_attributes(bei_employee_params)
      redirect_to bei_employees_path
    else
      load_resource
      render :edit
    end
  end

  def index
    @bei_employees = BeiEmployee.paginate(page: params[:page]).order('created_at asc')
  end

  def create
    @bei_employee = BeiEmployee.new(bei_employee_params)
    if @bei_employee.save
      redirect_to bei_employees_path
    else
      load_resource
      render :new
    end
  end

  def destroy
    if @bei_employee.destroy
      redirect_to bei_employees_path
    end
  end

  private

    def bei_employee_params
      params.require(:bei_employee).permit(:first_name, :middle_name, :last_name, :security_role, :email, :username, :create_helpdesk_account)
    end

end

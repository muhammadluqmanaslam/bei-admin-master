class UsersController < ApplicationController
  include Pagy::Backend
  load_and_authorize_resource :except => [:update_password,:change_password]
  before_action :build_resource,only: %i[new create update]
  before_action :load_resource,only: [:destroy]
  before_action :fetch_user, only: %i[index]

  def index
  end

  def get_users
    #index = 1 refers Client and index = 2 refers Employee
    if params[:index]=='2'
      @users = BeiEmployee.order('created_at ASC')
    else
      @users = Client.order('created_at ASC')
    end
    respond_to do |format|
      format.html
      format.json { render :json => @users}
    end
  end

  def change_password
    @user = current_user
  end

  def update_password
    if current_user.valid_password?(params[:old_password])
      if params[:user][:password] == params[:user][:password_confirmation]
        if params[:user][:password].length>=6
          flash[:notice] = "Your Password has been updated successfully."
          current_user.update_attributes(password: params[:user][:password])
          redirect_to master_template_path
        else
          flash.now.alert = "New Password Length must be more than 5 characters."
          @user = current_user
          render :change_password
        end
      else
        flash.now.alert = "New Password and Confirm Password did not match."
        @user = current_user
        render :change_password
      end
    else
      flash.now.alert = "Incorrect Password."
      @user = current_user
      render :change_password
    end

  end

  def show
    load_resource
  end

  def new
    @roles = Role.all
  end

  def edit
    load_resource
    find_category_and_role(@resource)
  end

  def create
    if params[:user][:role_id].present? && params[:user][:category_type].present? && params[:user][:user_type].present? && params[:user][:password].present? && params[:user][:password_confirmation].present?
      assign_user_credentitals
    end
    if @resource.save
      redirect_to users_path
    else
      @resource.category_type == "Employee" ? @users = BeiEmployee.order('created_at ASC') : @users = Client.order('created_at ASC')
      @roles = Role.order('created_at DESC')
      render :new
    end
  end

  def update
    @resource = User.find(params[:id])
    find_category_and_role(@resource)
    if params[:user][:password].blank? && params[:user][:password_confirmation].blank?
      params[:user].delete(:password)
      params[:user].delete(:password_confirmation)
    end
    if @resource.update_attributes(resource_params)
      redirect_to users_path
    else
      @resource.category_type == "Employee" ? @users = BeiEmployee.order('created_at ASC') : @users = Client.order('created_at ASC')
      @roles = Role.order('created_at DESC')
      render :edit
    end
  end

  def destroy
    destroy_resource
  end

  private
  def fetch_user
    users = User.order('created_at DESC')
    @users = users.paginate(:page => params[:page], per_page:10)
  end

  def resource_scope
    User.order('created_at DESC')
  end

  def load_collection
    @pagy, @collection = pagy(resource_scope.ordered)
  end

  def load_resource
    @resource ||= resource_scope.find params[:id]
  end

  def build_resource
    @resource ||= resource_scope.build
    @resource.attributes = resource_params
  end

  def save_resource
    return unless @resource.save
    redirect_to @resource, notice: 'User successfully saved.'
  end

  def destroy_resource
    return unless @resource.destroy
    redirect_to users_path, notice: 'User successfully deleted.'
  end

  def find_category_and_role(resource)
    resource.client_id.present? ? @resource.category_type = "Client" : @resource.category_type = "Employee"
    resource.client_id.present? ? @resource.user_type = resource.client_id : @resource.user_type = resource.bei_employee_id
    resource.category_type == "Employee" ? @users = BeiEmployee.order('created_at ASC') : @users = Client.order('created_at ASC')
    @roles = Role.all
    role = resource.role
  end

  def resource_params
    return {} unless params[:user]
    params[:user].permit(:password, :password_confirmation, :role_id)
  end

  def assign_user_credentitals
    @resource.category_type = params[:user][:category_type]
    @resource.user_type = params[:user][:user_type]
    if @resource.category_type == 'Employee'
      employee = BeiEmployee.find(@resource.user_type)
      @resource.bei_employee_id = @resource.user_type
      @resource.email = employee.email
      @resource.username = employee.username
    else
      client = Client.find(@resource.user_type)
      @resource.client_id = @resource.user_type
      @resource.email = client.email
      @resource.username = client.name
    end
    @resource.role_id = params[:user][:role_id]
  end

end

class FamiliesController < InheritedResources::Base
	before_action :stepper, only: %i[index]
  before_action :fetch_family, only: %i[index]
  before_action :find_family,only: [:edit,:update,:destroy]
  before_action :load_family_principal,only: [:edit,:new,:update,:create]
  before_action :find_task, only: %i[is_completed update create destroy]

  def find_task
    @task = Task.find(params[:task_id])
  end

  def find_family
    @family = Family.find(params[:id])
  end

  def new
    @family = Family.new
  end

  def create
    @family = Family.new(family_params)
		@family[:task_id] = params[:task_id]
    @family[:user_id] = current_user.id
    if @family.save && params[:task_id].present?
      redirect_to data_show_task_path(params[:task_id])
    else
      render :new
    end
  end

  def edit
  end

  def update
    @family.is_completed = false
    if @family.update_attributes(family_params) && params[:task_id].present?
      redirect_to params[:data_show].present? ? family_path(@family, task_id: params[:task_id]) : data_show_task_path(params[:task_id])
    else
			render :edit
    end
  end

  def destroy
    if @family.update_attributes(active: false) && params[:task_id].present?
      redirect_to data_show_task_path(params[:task_id],task_id: params[:task_id])
    else
      redirect_to clients_path
    end
  end

	private

  def family_params
    params.require(:family).permit(:name, :relationship, :related_to, :active)
  end

  def load_family_principal
    @principals = Principal.where("task_id = ?", params[:task_id])
  end

end

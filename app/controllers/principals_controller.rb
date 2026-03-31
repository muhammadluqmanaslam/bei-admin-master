class PrincipalsController < InheritedResources::Base
	before_action :stepper, only: %i[index]
  before_action :fetch_principal, only: %i[index]
  before_action :find_principal,only: [:edit,:update,:destroy]
  before_action :find_task,only: %i[is_completed update destroy create]

  def find_task
    @task = Task.find(params[:task_id])
  end

  def find_principal
    @principal = Principal.find(params[:id])
  end

  def edit
  end

  def new
    @principal = Principal.new
  end

  def create
    @principal = Principal.new(principal_params)
		@principal[:task_id] = params[:task_id]
    @principal[:user_id] = current_user.id
    if @principal.save && params[:task_id].present?
      redirect_to data_show_task_path(params[:task_id])
    else
      render :new
		end
  end

  def update
    @principal.is_completed = false
    if @principal.update_attributes(principal_params) && params[:task_id].present?
      redirect_to params[:data_show].present? ? principal_path(@principal, task_id: params[:task_id]) : data_show_task_path(@task.id, task_id: @task.id)
		else
			render :edit, :locals => {task_id: params[:task_id]}
		end
  end

  def destroy
    if @principal.update_attribute(:active, false) && params[:task_id].present?
      family = Family.where(related_to: @principal.id)
      family.update_all(related_to: nil)
      redirect_to data_show_task_path(params[:task_id], task_id: params[:task_id])
    else
      redirect_to clients_path
    end
	end

	private

	def principal_params
		params.require(:principal).permit(:name, :title, :officer, :ownership, :active)
	end

end

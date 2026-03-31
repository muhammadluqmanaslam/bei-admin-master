class BusinessesController < ApplicationController
	before_action :stepper, only: [:index,:is_completed]
	before_action :fetch_business, only: %i[index]
	before_action :find_business,only: [:show,:edit,:update,:destroy]
	before_action :find_task,only: %i[is_completed update create destroy]

	def find_task
		@task = Task.find(params[:task_id])
	end

	def find_business
		@business = Business.find(params[:id])
	end

	def new
		@business = Business.new
	end

	def create
  	@business = Business.new(business_params)
		@business[:task_id] = params[:task_id]
		@business[:user_id] = current_user.id
		if @business.save && params[:task_id].present?
			redirect_to data_show_task_path(params[:task_id])
		else
			render :new
		end
	end

  def edit
	end

	def update
		@business.is_completed = false
		if @business.update_attributes(business_params) && params[:task_id].present?
			redirect_to params[:data_show].present? ? business_path(@business, task_id: params[:task_id]) : data_show_task_path(params[:task_id], task_id: params[:task_id])
		else
			render :edit
    end
  end

	def destroy
		if @business.update_attribute(:active, false) && params[:task_id].present?
			redirect_to data_show_task_path(params[:task_id], task_id: params[:task_id])
		else
			redirect_to clients_path
		end
  end

	private

	def business_params
		params.require(:business).permit(:name, :ein, :date_purchased_or_sold, :address, :city, :state, :zip, :phone,:does_company_have_employees, :qualified_plan_sponsored, :entity_type, :active)
	end

end

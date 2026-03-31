class CompaniesController < InheritedResources::Base
	before_action :find_task,only: [:create, :update]
	before_action :find_company, only: [:edit, :update, :destroy, :show]

	def find_task
		@task = Task.find(params[:task_id])
	end

	def find_company
		@company = Company.find(params[:id])
	end

	def destroy
		if @company.destroy && params[:task_id].present?
			redirect_to data_show_task_path(params[:task_id],task_id: params[:task_id])
		else
			redirect_to clients_path
		end
	end

	def new
		@company = Company.new
		if Company.exists?(task_id: params[:task_id])
			@company = Company.find_by(task_id: params[:task_id])
			render :edit
		end
  end

  def create
		@company = Company.new(company_params)
		@company[:task_id] = params[:task_id]
		params[:task_id].present? ? @company[:user_id] = Task.find_by(id: params[:task_id])&.client&.user.id : @company[:user_id] = current_user.id
		errors = validating_data
		@company.is_completed = true
		if errors.present?
			flash[:alert] = "Your choices have been saved but "+errors
			@company.is_completed = false
		end
		if @company.save && params[:task_id].present?
			redirect_to @company.is_completed==false ? edit_company_path(@company, task_id: params[:task_id]) : data_show_task_path(params[:task_id])
		else
			render :new
		end
  end

	def edit
  end

	def show
	end

	def validating_data
		errors = ""
		errors += Company.company_name_exist(@company["company_name"])
		errors += Company.ein_valid(@company["ein"])
		errors += Company.fiscal_year_end_exist(@company["fiscal_year_end"])
		errors += Company.entity_type_exist(@company["entity_type"])
    errors += Company.payroll_frequency_exist(@company["payroll_frequency"])
	end

	def update
		if @company.update_attributes(company_params)
			errors = validating_data
			errors = "Your choices have been saved but " + errors if errors.present?
			errors.present? ? flash[:alert] = errors : ""
			errors.present? ? @company.is_completed = false : @company.is_completed = true
			if errors.present?
				@company.update(is_completed: false)
				errors.present?  ? "": errors+= "Fiscal Year end can't be blank"
				errors.present? ? flash[:alert] = errors : ""
				redirect_to params[:data_show].present? ? edit_company_path(@company, task_id: params[:task_id], data_show: true) : edit_company_path(@company, task_id: params[:task_id])
			else
				redirect_to params[:data_show].present? ? company_path(@company, task_id: params[:task_id]) : data_show_task_path(params[:task_id])
			end
		else
			render :edit
		end
	end

	private

	def note_params
		params.permit(:description)
	end

	def company_params
		params.require(:company).permit(:company_name, :ein, :fiscal_year_end, :entity_type, :naic_code, :payroll_provider, :payroll_frequency)
	end

end

class ContactsController < InheritedResources::Base

	before_action :stepper, only: %i[index]
	before_action :fetch_contact, only: %i[index]

	def update
		@change_request_mapping = ChangeRequestMapping.find(params[:id]).contact_change_request
		if @change_request_mapping.update_attributes(change_request_params)
      redirect_to view_requests_path
		else
			redirect_to view_requests_path
		end
	end

	def show
		@contact_change_request = ContactChangeRequest.find(params[:id])
	end

	def edit
		@change_request_mapping = ChangeRequestMapping.joins(:contact_change_request).find(params[:id]).contact_change_request
	end

	def save_contact_main_contact
		begin
			main_contact_role = Role.where(name: "Main Contact").first
			main_contact_user = User.find_by(role_id: main_contact_role.id)
			contact = Contact.find_by(task_id: session[:task_id])
			if contact.present?
				contact.update_attributes(company_name: find_company_name,email: main_contact_user.email,user_id: main_contact_user.id,is_completed: true,task_id: session[:task_id],role_id: main_contact_role.id)
			else
				Contact.create(company_name: find_company_name,email: main_contact_user.email,user_id: main_contact_user.id,is_completed: true,task_id: session[:task_id],role_id: main_contact_role.id)
			end
		rescue
			 return nil
		end
	end

	def destroy
		@change_request_mapping = ChangeRequestMapping.find(params[:id])
		if @change_request_mapping.destroy
			redirect_to view_requests_path
		end
	end

	def contact_change_request_index
		@q = ChangeRequestMapping.includes(:contact_change_request).joins(:contact_change_request).where("task_id=?", session[:task_id]).ransack(params[:q])
		@change_request_mappings = @q.result.paginate(:page => params[:page], per_page:10)
	end

	private


	def fetch_contact
    @contacts = Contact.where(task_id: params[:task_id]).order('created_at')
	end

	def change_request_params
		params.require(:contact_change_request).permit(:change_request)
	end

	def contact_params
		params.require(:contact).permit(:name, :company_name, :email, :roles, :rights)
	end

end

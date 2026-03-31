class GeneralsController < InheritedResources::Base
	before_action :stepper, only: %i[index]
	before_action :fetch_address, only: %i[index]
	before_action :find_current_task, only: %i[is_completed]


	private
		def fetch_address
			@q = AddressMapping.joins(:address).where("address_mappings.active=? and address_mappings.task_id =? ",true, session[:task_id]).ransack(params[:q])
			@address_mappings = @q.result
	end

	def general_params
		params.permit( :address, :contact_type, :number)
	end

end

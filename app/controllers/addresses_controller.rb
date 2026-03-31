class AddressesController < InheritedResources::Base
	before_action :fetch_address, only: %i[index]
	before_action :find_task, only: %i[create_new_address create update destroy]

	def find_task
		@task = Task.find(params[:task_id])
	end

	def load_address_type
		@address_types = AddressType.all
	end

	def find_address
		@address = Address.find(params[:id])
	end

	def find_address_mapping
		@address_mapping = AddressMapping.find(params[:address_mapping])
	end

	def show
		address_mapping = AddressMapping.find(params[:id])
		if address_mapping.address_type_id.present?
			@address_type = AddressType.find(address_mapping.address_type_id)
		end
		@address = Address.find(address_mapping.address_id)
	end

	def edit_address_call
		@new_address = Address.new(address_params)
		@new_address[:active] = true
		@new_address[:task_id] = params[:task_id]
		@new_address[:user_id] = current_user.id
	end

  def new
		@address = Address.new
		load_address_type
  end

	def create
		save_address
		if @address.save
			address_mapping = save_address_mapping
			redirect_to params[:data_show].present? ? address_path(address_mapping, task_id: params[:task_id]): data_show_task_path(params[:task_id])
		else
			load_address_type
			render :new
		end
	end

	def edit
		load_address_type
		find_address
		find_address_mapping
  end

	def update
		load_address_type
		@address = Address.find(params[:id])
		status = AddressMapping.where(task_id: params[:task_id],active: true).pluck("address_type_id").include?(params[:Address_Type].to_i)
		if status == true
			if AddressMapping.find(params[:address_mapping]).address_type_id.to_s != params[:Address_Type]
				flash[:alert] = "Address with this Address Type Already Exist"
			end
		end
		edit_address_call
		if !(flash[:alert].present?)
			if @new_address.save
				@address.update(active: false)
				new_address_mapping = AddressMapping.new
				@address.address_mappings.each do |p|
					address_mapping = AddressMapping.find(p.id)
					new_address_mapping.address_id = @new_address.id
					if address_mapping.id == params[:address_mapping].to_i
						new_address_mapping.address_type_id =  params[:Address_Type]
					else
						new_address_mapping.address_type_id = address_mapping.address_type_id
					end
					new_address_mapping.user_id = current_user.id
					new_address_mapping.task_id = params[:task_id]
					new_address_mapping.active = true
					new_address_mapping.save
				end
				@address.address_mappings.where(active: true).update(active: false)
				redirect_to params[:data_show].present? ? address_path(new_address_mapping.id, task_id: params[:task_id]) : data_show_task_path(params[:task_id])
			else
				@address.update_attributes(address_params)
				address_collection
				render :edit
			end
		else
			address_collection
			render :edit
		end
	end

	def destroy
		address = Address.find(params[:id])
		if address.address_mappings.where(active: true).count <= 1
			address.update(active: false)
		end
		address_mapping = AddressMapping.find(params[:address_mapping])
		if address_mapping.update(active: false) && params[:task_id].present?
      redirect_to data_show_task_path(params[:task_id])
    else
			redirect_to clients_path
		end
	end

	def save_address
		@addresses = Address.where(task_id: params[:task_id],active: true)
		status=true
		@addresses.each do |address|
			if address&.address_mappings.where(task_id: params[:task_id]).pluck(:address_type_id).include?(params[:Address_Type].to_i)				
				address.update_attributes(active: false)
				address.address_mappings.update_all(active: false)
				@address = Address.new(address_params)
				@address[:active] = true
				@address[:task_id] = params[:task_id]
				@address[:user_id] = current_user.id
				status = false
			end
		end
		if status
			@address = Address.new(address_params)
			@address[:active] = true
			@address[:task_id] = params[:task_id]
			@address[:user_id] = current_user.id
		end
	end

	def save_address_mapping
		address_mapping = AddressMapping.new
		address_mapping.address_type_id  = params[:Address_Type]
		address_mapping.address_id = @address.id
		address_mapping.active = true
		address_mapping.user_id = current_user.id
		address_mapping.task_id = params[:task_id]
		address_mapping.save
		return address_mapping
	end

	private

	def address_collection
		load_address_type
		@address_mapping = AddressMapping.find_by(address_id: params[:id])
	end

	def address_params
		params.require(:address).permit(:address1, :address2, :city, :state, :zip, :general_id,:active)
	end

	def address_mapping_params
		params.permit(:Address_Type)
	end

end

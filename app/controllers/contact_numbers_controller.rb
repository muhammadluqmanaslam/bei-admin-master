class ContactNumbersController < InheritedResources::Base


  def new
    @contact_number = ContactNumber.new
  end

  def create
    @contact_number = ContactNumber.new(contact_number_params)
		@contact_number[:task_id] = params[:task_id]
    @contact_number[:user_id] = current_user.id
    if check_contact_number_already_exist?(@contact_number)
      flash[:alert] = "Contact Number with this Contact type already exist"
      render :new
    elsif @contact_number.number.eql?("") && @contact_number.contact_type.eql?("")
      flash[:alert] = "Contact Number and Contact Type both cannot be empty"
      render :new
    else
      status = true
      @contact_numbers = ContactNumber.where(task_id: params[:task_id])
      @contact_numbers.each do |contact|
        if contact.contact_type.eql?(@contact_number.contact_type)
          contact.update_attributes(contact_number_params)
          status = false
          break
        end
      end
      if status
        @contact_number.save
      end
      redirect_to data_show_task_path(params[:task_id])
    end
  end

  def edit
    @contact_number = ContactNumber.find(params[:id])
  end

  def update
    @contact_number = ContactNumber.find(params[:id])
    status = ContactNumber.where(task_id: params[:task_id]).pluck("contact_type").include?(params[:contact_number][:contact_type])
    if status
      if @contact_number.contact_type != params[:contact_number][:contact_type]
        flash[:alert] = "Contact With this Contact Type, already exist."
      end
    end
    if params[:contact_number][:contact_type].eql?("") && params[:contact_number][:number].eql?("")
      flash[:alert] = "Contact Number and Contact Type both cannot be empty."
      render :edit
    elsif !(flash[:alert].present?)
      @contact_number.update_attributes(contact_number_params)
      redirect_to params[:show_data].present? ? contact_number_path(@contact_number, task_id: params[:task_id]): data_show_task_path(params[:task_id])
    else
      render :edit
    end
  end

  def destroy
    contact_number = ContactNumber.find(params[:id])
    if contact_number.update_attribute(:active, false) && params[:task_id].present?
			redirect_to data_show_task_path(params[:task_id])
    else
      redirect_to clients_path
		end
  end

  private

    def contact_number_params
      params.require(:contact_number).permit(:number, :contact_type, :general_id, :active)
    end

    def check_contact_number_already_exist?(contact_number)
      result = ContactNumber.where("number = ? and contact_type = ? and task_id = ? and active = ?",contact_number.number,contact_number.contact_type,session[:task_id], true)
      result.count > 0 ? true : false
    end

    def check_contact_number_is_exist?
      result = ContactNumber.where("number = ? and contact_type = ? and active = ?",params[:contact_number][:number],params[:contact_number][:contact_type], true)
      result.count > 0 ? true : false
    end

end

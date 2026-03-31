class ProjectsController < InheritedResources::Base

  before_action :find_project, only: %i[show edit destroy update]

  def find_project
    @project = Project.find(params[:id])
  end

  def load_project_templates
    id = @project.project_type
    @project_templates = ProjectTemplate.where("project_type = ?", id.to_i).root_templates.active_templates.collect{ |u| [ u.name, u.id]}
  end

  def index
    load_project_dropdowns
    @projects =  Project.includes(:project_template,plan: [:client]).joins(:project_template,plan: [:client]).paginate(page: params[:page]).order('projects.created_at DESC')
    @project_types = SubCategory.project_types
  end

  def find_projects_for_export
    load_project_dropdowns
    project_csv_hash = {}
    client = params[:project_filter][0].downcase
    client.present? ? client_id = Client.where("lower(name) LIKE ? ", "%#{client}%")&.pluck(:id) : client_id = ""
    plans = Plan.joins(:projects).where(client_id: client_id)&.pluck(:id) if client_id.present?
    plan = params[:project_filter][1].downcase
    plan.present? ? plan_id = Plan.where("lower(legal_plan_name) LIKE ? ", "%#{plan}%")&.pluck(:id) : plan_id = ""
    plan_id = plan_id & plans if plans.present? && plan_id.present?
    plan_id = [-1] if plan_id.blank? && ( client.present? || plan.present? )
    project_csv_hash['plan_id_in'] = plan_id if plan_id.present?
    plan_type = params[:project_filter][2].downcase
    plan_type.present? ? plan_type_id = SubCategory.plan_types.where("lower(name) LIKE ? ", "%#{plan_type}%")&.pluck(:id) : plan_type_id = []
    plan_type_id = [-1] if plan_type.present? && plan_type_id.blank?
    project_csv_hash['plan_plan_type_in'] = plan_type_id if plan_type_id.present?
    project_name = params[:project_filter][3].downcase
    project_csv_hash['name_cont'] = project_name if project_name.present?
    project_type = params[:project_filter][4].downcase
    project_type.present? ? project_type_id = SubCategory.project_types.where("lower(name) LIKE ? ", "%#{project_type}%")&.pluck(:id) : project_type_id = ""
    project_csv_hash['project_type_in'] = project_type_id if project_type_id.present?
    export_projects(project_csv_hash)
  end

  def export_projects(project_csv_hash)
    status = params[:project_filter][5].downcase
    project_csv_hash['status_cont'] = status if status.present?
    params[:project_filter][6].present? ? start_date = params[:project_filter][6].to_s : start_date = ""
    project_csv_hash['start_date_cont'] = start_date if start_date.present?
    params[:project_filter][7].present? ? end_date = params[:project_filter][7].to_s : end_date = ""
    project_csv_hash['end_date_cont'] = end_date if end_date.present?
    finalize_hash_method(project_csv_hash)
    @q = Project.joins(:plan).ransack(project_csv_hash)
    @projects = @q.result.order('created_at DESC').collect{ |u| { "project_id": u.id, "project_name": u.name, "project_template_id": u.project_template.id, "project_template_name": u.project_template&.name, "client_id": u.plan&.client_id, "client_name": u.plan&.client&.name, "plan_id": u.plan&.id, "legal_plan_name": u.plan&.legal_plan_name, "start_date":  u.start_date&.strftime('%D'), "end_date":  u.end_date&.strftime('%D'), "project_type": find_project_type(u.project_type), "ready_for_client": u.ready_for_client, "created_at": u.created_at.strftime("%m/%d/%y %I:%M %p"), "updated_at": u.updated_at.strftime("%m/%d/%y %I:%M %p")}}
    respond_to do |format|
      format.html
      format.json { render :json => @projects}
    end
  end

  def finalize_hash_method(project_csv_hash)
    hash = project_csv_hash.select{|key, array| array == [-1]}
    if (hash.count != project_csv_hash.count)
      hash.keys.each do |key|
        project_csv_hash.delete(key)
      end
    end
  end

  def new
    @project = Project.new
    projects_load_resource
  end

  def edit
    edit_projects_load_resource
  end

  def create
    @project = Project.new(project_params)
    @project.plan_id = params[:plan] if params[:plan].present?
    begin
      @project.name = SubCategory.find(params[:project][:project_type]).name + ' '  + ProjectTemplate.find(params[:project][:project_template_id]).name if project_params[:name].nil? || project_params[:name] == ""
    rescue
      @project.name = ""
    end
     create_new_project_template(@project) if @project.project_template.present? && @project.plan_id.present? && @project.project_type.present?
    if @project.save
      #Finding previous Data collection Task from client portal
      previous_task = @project.plan.client.tasks.last if @project.plan.client.tasks.present?
      #Now adding new task ready for client by sending email
      add_task(previous_task) if @project.ready_for_client
      if params[:plan].present?
        redirect_to plan_path(params[:plan])
      else
        redirect_to projects_path
      end
    else
      @project.project_type.present? ? template_load_resource : projects_load_resource
      @project.plan_id = params[:plan] if params[:plan].present?
      render :new
    end
  end

  def update
    previous_status = @project.ready_for_client
    project_params_updated = project_params.clone
    name = SubCategory.find(project_params[:project_type]).name + ' '  + ProjectTemplate.find(@project.project_template_id).name if !project_params[:name].present?
    project_params_updated[:name] = name if !project_params[:name].present?
    if @project.update_attributes(project_params_updated)
      previous_task = @project.plan.client.tasks.last if @project.ready_for_client == true && !previous_status && @project.plan.client.tasks.present?
      add_task(previous_task) if @project.ready_for_client&!previous_status
      if params[:template].present?
        redirect_to project_path(@project.id,plans: @project.plan.id)
      elsif params[:plan].present?
        redirect_to plan_path(params[:plan])
      else
        redirect_to projects_path
      end
    else
      @project_edit_disable = true
      edit_projects_load_resource
      @project.plan_id = params[:plan] if params[:plan].present?
      render :edit
    end
  end

  def show
    load_project_dropdowns
    @project_task_groups = @project.project_template&.project_task_groups.where("active = ? ", true).order(:sequence).reject{|t| t.name == "Group"} if @project.project_template&.project_task_groups.present?
    @project_tasks = @project.project_template&.project_tasks.where("active = ? ", true).order(:sequence) if @project.project_template&.project_tasks.present?
  end

  def find_template_tasks
    @project_task_group = ProjectTaskGroup.find(params[:id])
  end

  def destroy
    if @project.destroy
      @project.project_template.destroy
      if params[:plan].present?
        redirect_to plan_path(params[:plan])
      else
        redirect_to projects_path
      end
    else
      redirect_to projects_path
    end
  end

  def find_project_types
    @project_templates =  ProjectTemplate.where("project_type = ?", params[:id]).root_templates.active_templates.reject{ |t| t.name == 'Master Template'}.collect{ |u| {"id": u.id,"name": u.name}}
    respond_to do |format|
      format.html
      format.json { render :json => @project_templates}
    end
  end

  def show_template_tasks
    @dropdown_id = SubCategory.where(name: "Client Data Collection").last&.id
    @project_tasks = ProjectTask.left_joins(:bei_employee).where(project_task_group_id: params[:id]).order(:sequence)
    @project_task_group = ProjectTaskGroup.find(params[:id])
  end

  def find_sequence
    ProjectTaskGroup.maximum("sequence").present? ? sequence = ProjectTaskGroup.maximum("sequence")+1 : sequence = 1
  end

  def add_task(previous_task)
    task_name = @project.project_template.name
    stepper = {general: false,company: false,principal: false,family:  false,business: false,contact: false,plan: false,"5500": false,employee: false}
    new_task = Task.create(task_name: task_name,client_id: @project.plan&.client&.id,steppers: stepper)
    if UserMailer.task_email(@project.plan.client.email,@project.plan.legal_plan_name).deliver
      if @project.plan.client.user.present? && previous_task.present?
        user_id = @project.plan.client.user.id
        create_principals(previous_task,user_id,new_task)
        create_families(previous_task,user_id,new_task)
        create_businesses(previous_task,user_id,new_task)
        create_address(previous_task,user_id,new_task)
        create_contact_numbers(previous_task,user_id,new_task)
      end
    end
  end

  def project_task_sort
    if params[:id] == "-1"
      master_tasks = ProjectTask.joins(:project_task_group).where("project_task_groups.is_master_task_group = ? and project_tasks.active = ? and project_task_groups.active = ?", true,true,true).order(:sequence)
      template = ProjectTemplate.find_by("name = ?", "Master Template")
      project_tasks = master_tasks.where(project_template_id: template.id).order(:sequence) if template.present?
      sort_project_task(project_tasks)
    else
      project_tasks = ProjectTask.left_joins(:bei_employee).where("project_tasks.active = ? and project_task_group_id = ?",true, params[:id]).order(:sequence)
      sort_project_task(project_tasks)
    end
  end

  def sort_project_task(project_tasks)
    old = params[:old].to_i
    new = params[:new].to_i
    if old > new
      arr = project_tasks.order(:sequence).all[new..old]
      sequence = arr.pluck("sequence")
      counter = 0;
      sort_array = Array.new
      sort_array << arr.last
      arr.reverse.drop(1).reverse.each do |a|
        sort_array << a
      end
      sort_array.each do |master_task|
        master_task.update(sequence: sequence[counter])
        counter = counter + 1
      end
    else
      arr = project_tasks.order(:sequence).all[old..new]
      sequence = arr.pluck("sequence")
      counter = 0;
      sort_array = Array.new
      first = arr.first
      arr.drop(1).each do |a|
        sort_array << a
      end
      sort_array << first
      sort_array.each do |master_task|
        master_task.update(sequence: sequence[counter])
        counter = counter + 1
      end
    end
  end

  def project_task_group_sort
    if params[:id] == "-1"
      @project_task_groups = ProjectTaskGroup.joins(:project_template).where("is_master_task_group = ? and project_task_groups.active = ? and project_templates.name = ? and project_templates.active = ?", true,true,"Master Template",true).order(:sequence)
      sort_task_groups(@project_task_groups)
    else
      project = Project.find(params[:id])
      params[:group_present].present? && params[:group_present] == "false" ? @project_task_groups = project.project_template.project_task_groups.where("project_task_groups.active = ? and project_task_groups.name != ? ", true,"Group").order(:sequence) : @project_task_groups = project.project_template.project_task_groups.where("project_task_groups.active = ? ", true).order(:sequence)
      sort_task_groups(@project_task_groups)
    end
  end

  def project_template_task_group_sort
    @project_task_groups = ProjectTemplate.find(params[:id]).project_task_groups.where("project_task_groups.name != ? ","Group").order(:sequence)
    sort_task_groups(@project_task_groups)
  end

  def sort_task_groups(project_task_groups)
    old = params[:old].to_i
    new = params[:new].to_i
    if old > new
      arr = project_task_groups.all[new..old]
      sequence = arr.pluck("sequence")
      counter = 0;
      sort_array = Array.new
      sort_array << arr.last
      arr.reverse.drop(1).reverse.each do |a|
        sort_array << a
      end
      sort_array.each do |project_task_group|
        project_task_group.update(sequence: sequence[counter])
        counter = counter + 1
      end
    else
      arr = project_task_groups.order(:sequence).all[old..new]
      sequence = arr.pluck("sequence")
      counter = 0;
      sort_array = Array.new
      first = arr.first
      arr.drop(1).each do |a|
        sort_array << a
      end
      sort_array << first
      sort_array.each do |project_task_group|
        project_task_group.update(sequence: sequence[counter])
        counter = counter + 1
      end
    end
  end

  def bulk_project
    @project = Project.new
    @project_types = SubCategory.project_types&.sort_by(&:name)
    if params[:plan_ids].present?
      plan_ids = params[:plan_ids]
      plans_count = 0
      not_plan_ids = []
      plan_ids.each do |plan_id|
        if Plan.find_by(id: plan_id)
          plans_count += 1
        else
          not_plan_ids << plan_id
        end
      end
      render json: [plans_count: plans_count,not_plan_ids: not_plan_ids]
    end
  end

  def bulk_project_creation
    if params[:project][:file].present?
      file = params[:project][:file]
      file_type = file.present? ? file.path.split(".").last.to_s.downcase : ''
      if file.present? && (file_type == 'xlsx')
        spreadsheet = Project.open_spreadsheet(file)
        file_header = spreadsheet.row(1)
        header = ["Plan_Id", "Client Id", "Client Name", "Legal Plan Name", "Plan Type Id", "Plan Type", "Effective Date Of Service", "Plan End", "Admin Type Id", "Admin Type", "Irs Plan Number", "Software Plan Id", "Trust Id", "Investment Provider", "Plan Status Id", "Plan Status", "Created At", "Updated At"]
        if (file_header == header) && project_params[:project_type].present? && project_params[:project_template_id].present?
          plan_ids = spreadsheet.column(1).drop(1)
          not_plan_ids = []
          plan_ids.each do |plan_id|
            @project = Project.new(project_params)
            begin
              @project.plan_id = plan_id
              @project.name = SubCategory.find(params[:project][:project_type]).name + ' '  + ProjectTemplate.find(params[:project][:project_template_id]).name if project_params[:name].nil? || project_params[:name] == ""
              create_new_project_template(@project) if @project.project_template.present? && @project.plan_id.present? && @project.project_type.present?
              @project.save! ? '' : not_plan_ids << plan_id
            rescue
              not_plan_ids << plan_id
              @project.name = ""
            end
          end
          count = plan_ids.count - not_plan_ids.count
          user_mail = current_user.email
          if !not_plan_ids.present?
            BulkCreationMailer.successful_creation(count, not_plan_ids, user_mail).deliver
            email_to_clients(plan_ids)
            flash[:notice] = 'Project creation successful and email has been sent.'
            redirect_to bulk_creation_path
          else
            BulkCreationMailer.successful_creation(count, not_plan_ids, user_mail).deliver
            email_to_clients(plan_ids)
            flash[alert] = " Created #{count} projects. Plan not found on plan id/ids #{not_plan_ids}. Email sent. "
            redirect_to bulk_creation_path
          end
        elsif !project_params[:project_template_id].present? || !project_params[:project_type].present?
          flash.now[:alert] = 'Please fill all necessary fields!'
          @project = Project.new(project_params)
          @project_types = SubCategory.project_types&.sort_by(&:name)
          @project_templates = ProjectTemplate.where("project_type = ?",@project.project_type).root_templates.reject { |t| t.name == "Client Data Collection"}.collect{ |u| [ u.name, u.id]}
          render :bulk_project
        else
          flash.now[:alert] = "File format not matched. Try again!"
          render :bulk_project
        end
      else
        flash.now[:alert] = 'File not matched. Try again!'
        render :bulk_project
      end
    elsif params[:project][:file].nil?
      flash.now[:alert] = 'Attach a file'
      @project = Project.new(project_params)
      @project_types = SubCategory.project_types&.sort_by(&:name)
      @project_templates = ProjectTemplate.where("project_type = ?",@project.project_type).root_templates.reject { |t| t.name == "Client Data Collection"}.collect{ |u| [ u.name, u.id]}
      render :bulk_project
    end
  end

  def bulk_mail
    @clients = Client.all
  end

  def bulk_mail_process
    clients = Client.where(id: params[:client_ids])
    clients.each_with_index do |client, index|
      project_name = params[:project_names][index]
      subject = params[:mail_subject]
      message = params[:mail_info]
      # date_plans = Plan.where('extract(year  from effective_date_of_service) = ?', params[:plan_year])
      # plan = date_plans.where(client_id: client_id)
      BulkCreationMailer.bulk_mail(client.email, subject, message, project_name).deliver
    end
    # message = 'Mail successful to selected clients'
    # render json: [success: true, message: message]
    flash[:notice] = 'Mail successful to selected clients'
    flash.keep(:notice)
    respond_to do |format|
      format.json { render json: { location: bulk_mail_path } }
    end
  end

  def projects_for_clients
    load_project_dropdowns
    @projects = Project
      .joins(:plan).includes(:plan)
      .where("extract(year from effective_date_of_service) = ? and client_id IN (?)",
      params[:plan_year], params[:client_ids]).collect{ |u| { "client_id": u.plan&.client_id, "client_name": u.plan&.client&.name, "legal_plan_name": u.plan&.legal_plan_name, "plan_type": find_plan_type(u.plan.plan_type), "project_name": u.name, "project_type": find_project_type(u.project_type), "start_date":  u.start_date&.strftime('%D'), "end_date":  u.end_date&.strftime('%D'), "created_at": u.created_at&.strftime('%D')}}
    render json: [projects: @projects]
  end

  def render_bulk_project
    @project = Project.new(project_params)
  end

  private

  def project_params
    params.require(:project).permit(:plan_id, :project_type, :project_template_id, :start_date, :end_date, :ready_for_client, :name, :status)
  end

  def create_new_project_template(project)
    if @project.valid_date_range_required == nil
      template = project.project_template
      new_template = ProjectTemplate.create(name: template.name,description: template.description,project_type: template.project_type,editable: template.editable,include_census: template.include_census,data_collection_task_group: template.data_collection_task_group,is_root: false)
      @project.project_template = new_template
      previous_project_task_groups = template.project_task_groups.order(:sequence)
      previous_project_task_groups.each do |task_group|
        new_project_task_group = ProjectTaskGroup.create(project_template_id: new_template.id,name: task_group.name,active: task_group.active,sequence: find_sequence,is_master_task_group: false,master_task_group_reference: task_group&.master_task_group_reference)
        project_tasks = task_group.project_tasks.order(:sequence)
        project_tasks.each do |task|
          ProjectTask.maximum("sequence").present? ? sequence = ProjectTask.maximum("sequence")+1 : sequence = 1
          project_task = ProjectTask.create(bei_employee_id: task.bei_employee_id,active: task.active, project_template_id: new_template.id,name: task.name,project_task_group_id: new_project_task_group.id,time_code: task.time_code,assigned_to: task.assigned_to,review_step: task.review_step,confirmation_type: task.confirmation_type,days_to_complete: task.days_to_complete,workqueue: task.workqueue,sequence: sequence,master_task_reference: task&.master_task_reference,confirmation_message: task&.confirmation_message)
        end
      end
      add_include_census_task_group(new_template) if new_template.include_census == true && new_template.data_collection_task_group.present?
    end
  end

  def add_include_census_task_group(new_template)
    template = ProjectTemplate.root_templates.find_by("name = ? ", "Client Data Collection")
    task_group = template.project_task_groups.first if template.present? && template.project_task_groups.present?
    if task_group.present?
      new_project_task_group = ProjectTaskGroup.create(project_template_id: new_template.id,name: task_group.name,sequence: find_sequence,is_master_task_group: false,master_task_group_reference: task_group&.master_task_group_reference)
      project_tasks = task_group.project_tasks.order(:sequence)
      project_tasks.each do |task|
        ProjectTask.maximum("sequence").present? ? sequence = ProjectTask.maximum("sequence")+1 : sequence = 1
        project_task = ProjectTask.create(bei_employee_id: task.bei_employee_id,project_template_id: new_template.id,name: task.name,project_task_group_id: new_project_task_group.id,time_code: task.time_code,assigned_to: task.assigned_to,review_step: task.review_step,confirmation_type: task.confirmation_type,days_to_complete: task.days_to_complete,workqueue: task.workqueue,sequence: sequence,master_task_reference: task&.master_task_reference,confirmation_message: task.confirmation_message)
      end
    end
  end

  def template_load_resource
    @plans = Plan.order('created_at ASC')
    @project_templates = ProjectTemplate.where("project_type = ?",@project.project_type).root_templates.reject { |t| t.name == "Client Data Collection"}.collect{ |u| [ u.name, u.id]}
    @sub_categories = SubCategory.project_types&.sort_by(&:name)
  end

  def create_principals(previous_task,user_id,new_task)
    principals = Principal.where("task_id = ? and active =?",previous_task.id,false)
    principals.each do |principal|
      Principal.create(name: principal.name,title: principal.title,officer: principal.officer,ownership: principal.ownership,task_id: new_task.id,user_id: user_id)
    end
  end

  def create_families(previous_task,user_id,new_task)
    families = Family.where("task_id = ? and active = ?",previous_task.id,false)
    families.each do |family|
      Family.create(name: family.name,relationship: family.relationship,related_to: family.related_to,task_id: new_task.id,user_id: user_id)
    end
  end

  def create_businesses(previous_task,user_id,new_task)
    businesses = Business.where("task_id = ? and active = ?",previous_task.id,false)
    businesses.each do |business|
      Business.create(name: business.name,ein: business.ein,date_purchased_or_sold: business.date_purchased_or_sold ,address: business.address,city: business.city,state: business.state,zip: business.zip,phone: business.phone,does_company_have_employees: business.does_company_have_employees,qualified_plan_sponsored: business.qualified_plan_sponsored,entity_type: business.entity_type,task_id: new_task.id,user_id: user_id)
    end
  end

  def create_contact_numbers(previous_task,user_id,new_task)
    contact_numbers = ContactNumber.where("task_id = ? and active = ?", previous_task.id, false)
    contact_numbers.each do |contact_number|
      ContactNumber.create(number: contact_number.number,contact_type: contact_number.contact_type,task_id: new_task.id,user_id: user_id)
    end
  end

  def create_address(previous_task,user_id,new_task)
    addresses = Address.where("task_id = ? and active = ?",previous_task.id,true)
    addresses.each do |address|
      new_address = Address.create(address1: address.address1,address2: address.address2,city: address.city,state: address.state,zip: address.zip,task_id: new_task.id,user_id: user_id)
      address_mappings = address.address_mappings.where("task_id = ? and active = ?",previous_task.id,true)
      address_mappings.each do |address_mapping|
        AddressMapping.create(address_id: new_address.id,address_type_id: address_mapping.address_type_id,active: address_mapping.active,task_id: new_task.id,user_id: user_id)
      end
    end
  end

  def edit_projects_load_resource
    id = @project.project_type
    @project_templates = ProjectTemplate.where("project_type = ? and is_root = ? ", id.to_i, false).collect{ |u| [ u.name, u.id]}
    @plans = Plan.order('created_at ASC')
    @sub_categories = SubCategory.project_types&.sort_by(&:name)
  end

  def find_project_type(subcategory_id)
    @project_types.detect{|project| project.id == subcategory_id.to_i}&.name if subcategory_id.present? && @project_types.present?
  end

  def find_plan_type(subcategory_id)
    @plan_types.detect{|plan| plan.id == subcategory_id.to_i }&.name if subcategory_id.present? && @plan_types.present?
  end

  def email_to_clients(plan_ids)
    Plan.joins(:client,:projects).includes(:client,:projects).where(id: plan_ids).each do |plan|
      client_mail = plan.client.email
      project_name = plan.projects.last.name
      BulkCreationMailer.clients_email(client_mail, project_name).deliver
    end
  end

end

class ProjectTasksController < InheritedResources::Base

  before_action :find_project_task, only: %i[show master_task_show edit destroy update master_task_edit master_task_update master_task_destroy]
  before_action :load_message_and_note_resource, only: %i[master_template reports_workqueue show]

  def find_project_task
    @project_task = ProjectTask.find(params[:id])
  end

  def load_message_and_note_resource
    #@receivers = BeiEmployee.order('created_at DESC')
    @employee_messages = EmployeeMessage.order('created_at DESC')
    @employee_notes = EmployeeNote.order('created_at DESC').limit(10)
  end

  def new
    @project_task  = ProjectTask.new
    load_project_task_dropdowns
    params[:template].present? ? load_task_group_and_employees : load_template_task_group
    @templates = show_all_project_template
  end

  def edit
    find_project_task
    load_project_task_dropdowns
    load_project_template
    @project_task_groups = @project_task.project_template.project_task_groups
    @employees =  BeiEmployee.all.collect{ |u| [ u.username, u.id]}
    @templates = show_all_project_template
  end

  def master_task_edit
    load_project_task_dropdowns
    load_master_template_task_group
    load_project_template
    @templates = ProjectTemplate.root_templates.active_templates
  end

  def create
    @project_task  = ProjectTask.new(project_task_params)
    sequence = project_task_sequence
    @project_task.sequence = sequence
    if @project_task.save
      if params[:task_group].present? && params[:template].present? && params[:project_show_reference]
        redirect_to show_template_task_project_path(params[:task_group],project_task_group: params[:task_group])
      elsif params[:task_group].present? && params[:template].present?
        redirect_to show_template_task_project_path(params[:task_group])
      else
        redirect_to project_tasks_path
      end
    else
      load_project_task_dropdowns
      load_template_task_group
      @templates = show_all_project_template
      render :new
    end
  end

  def master_template
    @master_task_groups = ProjectTaskGroup
      .joins(:project_template, :project_tasks)
      .includes(:project_template, :project_tasks)
      .where("project_task_groups.active = ? and project_task_groups.is_master_task_group = ? and project_templates.name=?",
      true, true, "Master Template"
      ).order(:sequence).uniq
    @projects = find_projects_in_dashboard
    params[:plan].present? ? @projects = @projects.where('legal_plan_name ~* ?', params[:plan]) : @projects = @projects.uniq
    @confirmation_types = SubCategory.confirmation_types&.sort_by(&:name)
    project_lists = @dashboard_projects.where("project_task_groups.master_task_group_reference IS NULL").uniq
    project_lists.each do |project|
      task_groups = project.project_template.project_task_groups
      task_groups.each do |task_group|
        if !(@master_task_groups.pluck("name").include?(task_group.name))
          @master_task_groups = @master_task_groups + [task_group]
        end
      end
    end
    @custom_tasks = []
    custom_project_task = Project
    .includes(project_template: [project_task_groups: :project_tasks])
    .joins(project_template: [project_task_groups: :project_tasks])
    .where("project_task_groups.master_task_group_reference IS NOT NULL AND project_tasks.master_task_reference IS NULL").uniq
    custom_project_task.each do |project|
      task_groups = project.project_template.project_task_groups
      task_groups.each do |task_group|
        task_group.project_tasks.each do |project_task|
          if !(@custom_tasks.pluck("name").include?(project_task.name))
            @custom_tasks = @custom_tasks + [project_task]
          end
        end
      end
    end
  end

  def confirmation_type
    task = ProjectTask.find(params[:id])
    task.value = {} unless task.value.present?
    if task.value.values.any?{ |i| i["#{params[:value]}"]}
      flash[:alert] = 'The task was already confirmed by another process.'
    else
      task.value['n/a'] = "#{params[:value]} - #{params[:date]} ( #{current_user.username} )" if params[:value] == 'N/A'
      task.value['confirm'] = "#{params[:value]} - #{params[:date]} ( #{current_user.username} )" if params[:value] == 'Confirm Task'
      task.value['peer_review'] = "#{params[:value]} - #{params[:date]} ( #{current_user.username} )" if params[:value] == 'Peer Review'
      task.value['checkbox'] = "#{params[:value]}: #{params[:date]} ( #{current_user.username} )" if params[:type] == 'checkbox'
      task.value['radio'] = "#{params[:value]}: #{params[:date]} ( #{current_user.username} )" if params[:type] == 'radio'
      task.value['percentage'] = "#{params[:value]}: #{params[:date]} ( #{current_user.username} )" if params[:type] == 'text'
    end
    task.update(value: nil) if params[:value] == 'Reset'
    if (SubCategory.confirmation_types.find(task&.confirmation_type)&.name.include?('+') && task.value&.count == 2)
      task.completed_on = Date.current
      task.status = true
    elsif( !SubCategory.confirmation_types.find(task&.confirmation_type)&.name.include?('+') && task&.value&.count.present?)
      task.completed_on = Date.current
      task.status = true
    else
      task.completed_on = nil
      task.status = false
    end
    task.save!
  end

  def reports_workqueue
    @work_queues = Category.find_by(category_type: "Workqueue")&.sub_categories.order('name ASC').active_sub_categories
    @projects = Project
    .includes(project_template: [project_task_groups: :project_tasks])
    .joins(project_template: [project_task_groups: :project_tasks])
  end

  def master_task_new
    load_project_task_dropdowns
    load_master_template_task_group
    @project_task = ProjectTask.new
    @templates = ProjectTemplate.root_templates.active_templates
  end

  def create_master_task
    @project_task  = ProjectTask.new(project_task_params)
    sequence = project_task_sequence
    @project_task.sequence = sequence
    if @project_task.save
      if params[:task_group].present? && params[:template].present? && params[:master_task_group_show]
        redirect_to master_task_group_show_path(params[:task_group])
      else
        redirect_to master_tasks_path
      end
    else
      load_master_template_task_group
      load_project_task_dropdowns
      @templates = ProjectTemplate.root_templates.active_templates
      render :master_task_new
    end
  end

  def find_task_group
    @project_tasks = ProjectTask.where(project_task_group_id: params[:id]).order(:sequence)
    respond_to do |format|
      format.html
      format.json { render :json => @project_tasks}
    end
  end

  def show
    @dropdown_id = SubCategory.where(name: "Client Data Collection").last&.id
  end

  def master_task_show
    @dropdown_id = SubCategory.where(name: "Client Data Collection").last&.id
  end

  def update
    if @project_task.update_attributes(project_task_params)
      if params[:task_group].present? && params[:template].present? && params[:project_show_reference]
        redirect_to show_template_task_project_path(params[:task_group],project_task_group: params[:task_group])
      elsif params[:task_group].present? && params[:template].present?
        redirect_to show_template_task_project_path(params[:task_group])
      elsif params[:task].present? && params[:project_show_reference]
        redirect_to project_task_path(params[:task],project_task_group: @project_task.project_task_group)
      elsif params[:task].present?
        redirect_to project_task_path(params[:task],template_present: true)
      else
        redirect_to project_tasks_path
      end
    else
      load_project_task_dropdowns
      load_template_task_group
      load_project_template
      load_project_task_dropdowns
      @templates = show_all_project_template
      @project_task.project_task_group_id = params[:task_group] if params[:task_group].present?
      render :edit
    end
  end

  def master_task_update
    if @project_task.update_attributes(project_task_params)
      if params[:master_task].present?
        redirect_to master_task_show_path(params[:master_task])
      elsif params[:task_group].present? && params[:template].present? && params[:master_task_group_show]
        redirect_to master_task_group_show_path(params[:task_group])
      else
        redirect_to master_tasks_path
      end
    else
      load_project_task_dropdowns
      load_master_template_task_group
      load_project_template
      @templates = ProjectTemplate.root_templates.active_templates
      render :master_task_edit
    end
  end

   def master_task_index
    SubCategory.confirmation_types
    @dropdown_id = SubCategory.where(name: "Client Data Collection").last&.id
    load_master_task_groups
    find_master_tasks.order(:sequence)
  end

  def index
    @dropdown_id = SubCategory.where(name: "Client Data Collection").last&.id
    @project_tasks = ProjectTask.joins(:project_task_group).where("project_task_groups.is_master_task_group = ? and project_tasks.active = ? and project_task_groups.active = ?", false, true, true)
  end

  def destroy
    if @project_task.destroy
      if params[:task_group].present? && params[:template].present? && params[:project_show_reference]
        redirect_to show_template_task_project_path(params[:task_group],project_task_group: params[:task_group])
      elsif params[:task_group].present? && params[:template].present?
        redirect_to show_template_task_project_path(params[:task_group])
      else
        redirect_to project_tasks_path
      end
    else
      redirect_to show_template_task_project_path(@project_task.project_task_group_id)
    end
  end

  def master_task_destroy
    if @project_task.destroy
      if params[:task_group].present? && params[:template].present? && params[:master_task_group_show]
        redirect_to master_task_group_show_path(params[:task_group])
      else
        redirect_to master_tasks_path
      end
    else
      redirect_to master_tasks_path
    end
  end

  def find_template_task_group
    @project_task_groups =  ProjectTaskGroup.where("project_template_id = ? and is_master_task_group = ? and active = ? ", params[:id], false, true).collect{ |u| {"id": u.id,"name": u.name}}
    respond_to do |format|
      format.html
      format.json { render :json => @project_task_groups}
    end
  end

  def find_master_template_task_group
    @project_task_groups =  ProjectTaskGroup.where("project_template_id = ? and is_master_task_group = ? and active = ?", params[:id], true, true).order('name ASC').collect{ |u| {"id": u.id,"name": u.name}}
    respond_to do |format|
      format.html
      format.json { render :json => @project_task_groups}
    end
  end

  def find_tasks
    @master_task_groups =  ProjectTask.where("project_task_group_id = ? and active = ?", params[:id], true)
    respond_to do |format|
      format.html
      format.json { render :json => @master_task_groups}
    end
  end

  def find_workqueue
    @employee_messages = EmployeeMessage.order('created_at DESC')
    @employee_notes = EmployeeNote.order('created_at DESC')
    if params[:confirmation_value] == "0" && params[:status_value] == "0"
      @project_tasks = ProjectTask.includes(:project_task_group, project_template: [projects: [plan: [:client]]]).joins(:project_task_group,project_template: [projects: [plan: [:client]]]).where(" workqueue = ? and project_templates.is_root = ? and project_tasks.status = ? and project_tasks.active = ?",params[:id],false,false,false)
    elsif (params[:status_value] == "0" && params[:confirmation_value] == "")
      @project_tasks = ProjectTask.includes(:project_task_group, project_template: [projects: [plan: [:client]]]).joins(:project_task_group,project_template: [projects: [plan: [:client]]]).where(" workqueue = ? and project_templates.is_root = ? and project_tasks.active = ?",params[:id],false,false)
    elsif (params[:status_value] == "1" && params[:confirmation_value] == "")
      @project_tasks = ProjectTask.includes(:project_task_group, project_template: [projects: [plan: [:client]]]).joins(:project_task_group,project_template: [projects: [plan: [:client]]]).where(" workqueue = ? and project_templates.is_root = ? and project_tasks.active = ?",params[:id],false,true)
    elsif (params[:status_value] == "" && params[:confirmation_value] == "0")
      @project_tasks = ProjectTask.includes(:project_task_group, project_template: [projects: [plan: [:client]]]).joins(:project_task_group,project_template: [projects: [plan: [:client]]]).where(" workqueue = ? and project_templates.is_root = ? and project_tasks.status = ?",params[:id],false,false)
    elsif (params[:status_value] == "" && params[:confirmation_value] == "1")
      @project_tasks = ProjectTask.includes(:project_task_group, project_template: [projects: [plan: [:client]]]).joins(:project_task_group,project_template: [projects: [plan: [:client]]]).where(" workqueue = ? and project_templates.is_root = ? and project_tasks.status = ?",params[:id],false,true)
    elsif  (params[:confirmation_value] == "1" && params[:status_value] == "0")
      @project_tasks = ProjectTask.includes(:project_task_group, project_template: [projects: [plan: [:client]]]).joins(:project_task_group,project_template: [projects: [plan: [:client]]]).where(" workqueue = ? and project_templates.is_root = ? and project_tasks.status = ? and project_tasks.active = ? ",params[:id],false,true,false)
    elsif  (params[:confirmation_value] == "0" && params[:status_value] == "1")
      @project_tasks = ProjectTask.includes(:project_task_group, project_template: [projects: [plan: [:client]]]).joins(:project_task_group,project_template: [projects: [plan: [:client]]]).where(" workqueue = ? and project_templates.is_root = ? and project_tasks.status = ? and project_tasks.active = ? ",params[:id],false,false,true)
    elsif (params[:confirmation_value] == "1" && params[:status_value] == "1")
      @project_tasks = ProjectTask.includes(:project_task_group, project_template: [projects: [plan: [:client]]]).joins(:project_task_group,project_template: [projects: [plan: [:client]]]).where(" workqueue = ? and project_templates.is_root = ? and project_tasks.status = ? and project_tasks.active = ?",params[:id],false,true,true)
    else
      @project_tasks = ProjectTask.includes(:project_task_group, project_template: [projects: [plan: [:client]]]).joins(:project_task_group,project_template: [projects: [plan: [:client]]]).where(" workqueue = ? and project_templates.is_root = ?",params[:id],false)
    end
    @projects = []
    @plans = []
    @confirmation_types = []
    @clients = []
    @project_task_groups = []
    @project_tasks.each do |project_task|
      if project_task.project_template.is_root == false
        @projects << project_task.project_template.projects.first
        @plans << project_task.project_template.projects&.first&.plan
        @clients << project_task.project_template.projects&.first&.plan.client.name
      end
      project_task.confirmation_type.present? ? @confirmation_types << SubCategory.confirmation_types.find(project_task.confirmation_type)&.name  : @confirmation_types << ""
      @project_task_groups << project_task.project_task_group.name
    end
    respond_to do |format|
      format.html
      format.json { render :json => {:project_task => @project_tasks,:client => @clients,:project_task_groups => @project_task_groups,:plan => @plans,:project => @projects, :confirmation_type => @confirmation_types}}
    end
  end

  private

    def load_project_task_dropdowns
      @assigned_to = SubCategory.assigned_to&.sort_by(&:name)
      @time_code = SubCategory.time_codes&.sort_by(&:name)
      @workqueue = SubCategory.workqueues&.sort_by(&:name)
      @confirmation_types = SubCategory.confirmation_types&.sort_by(&:name)
    end

    def project_task_params
      params.require(:project_task).permit(:confirmation_message,:project_template_id, :name, :project_task_group_id, :time_code, :assigned_to, :review_step, :days_to_complete, :confirmation_type, :workqueue, :active, :bei_employee_id)
    end

    def show_all_project_template
      @project_templates = ProjectTemplate.all.order('name ASC')
    end

    def find_master_tasks
      master_tasks = ProjectTask.joins(:project_task_group).where("project_task_groups.is_master_task_group = ? and project_tasks.active = ? and project_task_groups.active = ?", true, true, true).order(:sequence)
      template = ProjectTemplate.find_by("name = ?", "Master Template")
      @master_tasks = master_tasks.where(project_template_id: template.id) if template.present?
    end

    def find_project_tasks
      @master_tasks = ProjectTask.joins(:project_task_group).where("project_task_groups.is_master_task_group = ? and project_tasks.active = ? and project_task_groups.active = ?", false, true, true).order(:sequence)
    end

    def project_task_sequence
      ProjectTask.maximum("sequence").present? ? sequence = ProjectTask.maximum("sequence")+1 : sequence = 1
    end

    def remove_extra_task_groups(new_task_groups,master_task_groups)
      name = master_task_groups.pluck("name")
      task_groups = Array.new
      new_task_groups.each do |task_group|
       task_groups << task_group if task_group.name!= "Group" && !name.include?(task_group.name)
      end
      return task_groups
    end

    def load_task_group_and_employees
      @project_task_groups = ProjectTemplate.find(params[:template]).project_task_groups.order(:name)
      @employees = BeiEmployee.all&.order(:username)&.collect{ |u| [ u.username, u.id]}
    end

    def load_template_task_group
      @project_task_groups = ProjectTaskGroup.where("active = ? and is_master_task_group = ?", true, false)
      @employees =  BeiEmployee.all.collect{ |u| [ u.username, u.id]}
    end

    def load_project_template
      id = @project_task.project_template_id
      @project_templates = ProjectTaskGroup.where(project_template_id: id).collect{|u| [u.name,u.id]}
    end

    def load_project_task_groups
      @master_task_group = ProjectTaskGroup.where("active = ? and is_master_task_group = ?", true, true).order('name ASC')
    end

    def load_master_template_task_group
      @project_task_groups = load_project_task_groups
      @employees =  BeiEmployee.all&.order('username ASC').collect{ |u| [ u.username, u.id]}
    end

    def find_projects_in_dashboard
      @dashboard_projects = Project.joins(:plan,project_template: [project_task_groups: :project_tasks]).includes(:plan,project_template: [project_task_groups: :project_tasks])
    end

end

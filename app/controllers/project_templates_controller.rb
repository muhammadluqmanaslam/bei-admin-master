class ProjectTemplatesController < InheritedResources::Base

  before_action :find_project_template, only: %i[show edit destroy update]

  def find_project_template
    @project_template = ProjectTemplate.find(params[:id])
  end

  def load_project_type
    @project_types = Category.find_by(category_type: "Project Type")&.sub_categories&.order('name ASC')&.active_sub_categories
  end

  def new
    @project_template = ProjectTemplate.new
    load_project_type
  end

  def edit
    load_project_type
  end

  def create
    @project_template = ProjectTemplate.new(project_template_params)
    if @project_template.include_census
      add_task_group_reference
    end
    dropdown_id = find_dropdown
    template = ProjectTemplate.find_by(project_type: dropdown_id) if dropdown_id.present?
    previous_project_template = ProjectTemplate.where("project_type = ?",@project_template.project_type).root_templates.active_templates.last
    previous_project_task_groups = previous_project_template.project_task_groups.order(:sequence) if previous_project_template.present?
    if @project_template.save
      find_previous_task_groups(@project_template.id,previous_project_template,previous_project_task_groups) if previous_project_task_groups.present? 
      redirect_to project_templates_path
    else
      load_project_type
      render :new
    end
  end

  def find_templates_for_export
    @project_types = Category.find_by(category_type: "Project Type")&.sub_categories.active_sub_categories
    project_template_name = params[:template_filter][0].downcase
    project_type = params[:template_filter][1].downcase
    project_type.present? ? project_type_id = SubCategory.project_types.where("lower(name) LIKE ? ", "%#{project_type}%")&.pluck(:id) : project_type_id = []
    project_type_id = [-1] if project_type.present? && project_type_id.blank?
    description = params[:template_filter][2].downcase
    params[:template_filter][3] == ''  ? status_value = "" : status_value = find_active_templates(params[:template_filter][3])
    @q = ProjectTemplate.ransack(name_cont: project_template_name, project_type_in: project_type_id, description_cont: description,active_eq: status_value,is_root_eq: true)
    @templates = @q.result.order('created_at DESC').collect{ |u| {"project_template_id": u.id, "project_template_name": u.name, "description": u.description, "project_type_mapping": u.project_type_mappings, "project_type_id": u.project_type, "project_type_name": find_project_type(u.project_type), "editable": u.editable, "include_census": u.include_census, "data_collection_task_group": u.data_collection_task_group, "is_root": u.is_root, "active": u.active, "created_at": u.created_at.strftime("%m/%d/%y %I:%M %p"), "updated_at": u.updated_at.strftime("%m/%d/%y %I:%M %p")}}
    respond_to do |format|
      format.html
      format.json { render :json => @templates}
    end
  end

  def show
    data_collection_task_group = ProjectTaskGroup.find(@project_template.data_collection_task_group) if @project_template.data_collection_task_group.present?
    @project_type = SubCategory.find(@project_template.project_type)&.name if SubCategory.exists?(@project_template.project_type)
    data_collection_task_group.present? ? @project_task_groups = @project_template&.project_task_groups&.order(:sequence) + [data_collection_task_group] :  @project_task_groups = @project_template&.project_task_groups&.order(:sequence)
    @project_tasks = @project_template.project_tasks&.order(:sequence)
  end

  def update
    find_dropdown
    @project_template.include_census ? previous_include_census = true : previous_include_census = false
    if @project_template.update_attributes(project_template_params)
      if @project_template.include_census && previous_include_census == false
        @project_template.update(data_collection_task_group: add_task_group_reference) if add_task_group_reference.present?  
      else
        @project_template.data_collection_task_group = nil
        @project_template.save
      end
      if params[:template].present?
        redirect_to project_template_path(params[:template])
      else
        redirect_to project_templates_path
      end
    else
      load_project_type
      render :edit
    end
  end

  def index
    @project_templates = ProjectTemplate.root_templates.where.not(name: 'Client Data Collection').paginate(page: params[:page]).order('created_at desc')
    @project_types = Category.find_by(category_type: "Project Type")&.sub_categories.active_sub_categories
  end

  def load_master_template_task_group
    @project_task_groups = ProjectTemplate.root_templates.find_by("project_type = ? ", @project_template.project_type)&.project_task_groups.order('name ASC')
  end

  def destroy
    if @project_template.destroy
      redirect_to project_templates_path
    else
      redirect_to project_templates_path
    end
  end

  def find_previous_task_groups(id,previous_project_template,previous_project_task_groups)
    previous_project_task_groups.each do |task_group|
      new_project_task_group = ProjectTaskGroup.create(project_template_id: id,name: task_group.name,sequence: find_sequence,is_master_task_group: false, master_task_group_reference: task_group.id)
      project_tasks = task_group.project_tasks.order(:sequence)
      project_tasks.each do |task|
        ProjectTask.maximum("sequence").present? ? sequence = ProjectTask.maximum("sequence")+1 : sequence = 1
        project_task = ProjectTask.create(bei_employee_id: task.bei_employee_id,project_template_id: id,name: task.name,project_task_group_id: new_project_task_group.id,time_code: task.time_code,assigned_to: task.assigned_to,review_step: task.review_step,days_to_complete: task.days_to_complete,workqueue: task.workqueue,sequence: sequence,confirmation_type: task.confirmation_type, master_task_reference: task.id,confirmation_message: task.confirmation_message)
      end
    end
  end

  def find_sequence
    ProjectTaskGroup.maximum("sequence").present? ? sequence = ProjectTaskGroup.maximum("sequence")+1 : sequence = 1
  end

  def add_task_group_reference()
    template = ProjectTemplate.root_templates.find_by("name = ?", "Client Data Collection")
    task_group = template.project_task_groups.first if template.present? && template.project_task_groups.present?
    @project_template.data_collection_task_group = task_group.id if task_group.present?
  end

  private

  def find_dropdown
    dropdown_id = SubCategory.where(name: "Client Data Collection").last&.id
    dropdown_id == @project_template.project_type.to_i  ? @project_template.editable = false : @project_template.editable = true
  end

  def project_template_params
    params.require(:project_template).permit(:name, :project_type, :description, :include_census, :active)
  end

  def find_active_templates(status)
    status == "Active" ? true : false
  end

  def find_project_type(subcategory_id)
    @project_types.detect{|project| project.id == subcategory_id.to_i}&.name if subcategory_id.present? && @project_types.present?
  end

end

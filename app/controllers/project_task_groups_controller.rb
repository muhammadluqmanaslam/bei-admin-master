class ProjectTaskGroupsController < InheritedResources::Base
  before_action :find_project_task_group, only: %i[show edit destroy update master_task_group_edit master_task_group_update master_task_group_destroy]

  def find_project_task_group
    @project_task_group = ProjectTaskGroup.find(params[:id])
  end

  def edit
    load_project_templates
  end

  def master_task_group_edit
    load_root_templates
    @is_master_task_group = true
  end

  def new
    load_project_templates
    @project_task_group = ProjectTaskGroup.new
  end

  def master_task_group_new
    load_project_templates
    @project_task_group = ProjectTaskGroup.new
  end

  def create
    @project_task_group = ProjectTaskGroup.new(project_task_group_params)
    @project_task_group.project_template_id = params[:template] if params[:template].present?
    ProjectTaskGroup.maximum("sequence").present? ? @project_task_group.sequence = ProjectTaskGroup.maximum("sequence")+1 : @project_task_group.sequence = 1
    @project_task_group.is_master_task_group = false
    if @project_task_group.save
      if params[:project].present? && params[:template].present?
        redirect_to project_path(params[:project],plans: Project.find(params[:project]).plan)
      elsif params[:template].present?
          redirect_to project_template_path(params[:template])
      else
        redirect_to project_task_groups_path
      end
    else
      @project_task_group.project_template_id = params[:template] if params[:template].present?
      load_project_templates
      render :new
    end
  end

  def master_task_group_create
    @project_task_group = ProjectTaskGroup.new(project_task_group_params)
    @project_task_group.project_template_id = params[:template] if params[:template].present?
    ProjectTaskGroup.maximum("sequence").present? ? @project_task_group.sequence = ProjectTaskGroup.maximum("sequence")+1 : @project_task_group.sequence = 1
    @project_task_group.is_master_task_group = true
    if @project_task_group.save
        redirect_to master_task_groups_path
    else
      @is_master_task_group = true
      load_root_templates
      render :master_task_group_new
    end
  end

  def update
    if @project_task_group.update_attributes(project_task_group_params)
      if params[:project].present? && params[:template].present? && !params[:project_show_reference]
        redirect_to project_path(params[:project])
      elsif params[:project_show_reference] && params[:project].present?
        redirect_to project_path(params[:project],plans: Project.find(params[:project]).plan)
      elsif params[:project_show_reference] && params[:project_task_group].present?
        redirect_to show_template_task_project_path(params[:project_task_group_id],project_task_group: @project_task_group)
      elsif params[:project_task_group_id].present?
        redirect_to show_template_task_project_path(params[:project_task_group_id])
      elsif params[:task_group].present?
        redirect_to project_task_group_path(params[:task_group])
      else
        redirect_to project_task_groups_path
      end
    else
      @project_task_group.project_template_id = params[:template] if params[:template].present?
      load_project_templates
      if params[:project_task_group_id].present?
        render :edit,:locals => {project_task_groups: @project_task_group.id}
      else
        render :edit,:locals => {template: @project_task_group.project_template_id}
      end
    end
  end

  def master_task_group_update
    if @project_task_group.update_attributes(project_task_group_params)
      if params[:master_task_group]
        redirect_to master_task_group_show_path(@project_task_group)
      else
        redirect_to master_task_groups_path
      end
    else
      @is_master_task_group = true
      load_root_templates
      render :master_task_group_edit
    end
  end

  def index
    @dropdown_id = SubCategory.where(name: "Client Data Collection").last&.id
    @project_task_groups = ProjectTaskGroup.joins(:project_template).where("is_master_task_group = ? and project_task_groups.active = ?", false, true).order(:sequence)
  end

  def show
    @dropdown_id = SubCategory.where(name: "Client Data Collection").last&.id
    @project_tasks = @project_task_group.project_tasks
  end

  def master_task_group_index
    @dropdown_id = SubCategory.where(name: "Client Data Collection").last&.id
    @project_task_groups = ProjectTaskGroup.joins(:project_template).where("is_master_task_group = ? and project_task_groups.active = ? and project_templates.name = ?", true, true, "Master Template").order(:sequence)
  end

  def destroy
    if @project_task_group.destroy
      if params[:project].present? && params[:template].present? && !params[:project_show_reference]
        redirect_to project_path(params[:project])
      elsif params[:project].present? && params[:template].present? && params[:project_show_reference]
        redirect_to project_path(params[:project],plans: Project.find(params[:project]).plan)
      elsif params[:template].present?
          redirect_to project_template_path(params[:template])
      else
        redirect_to project_task_groups_path
      end
    else
      redirect_to project_task_groups_path
    end
  end

  def master_task_group_destroy
    if @project_task_group.destroy
      redirect_to master_task_groups_path
    else
      redirect_to master_task_groups_path
    end
  end

  def master_task_group_show
    @project_task_group = ProjectTaskGroup.find(params[:id])
    @project_tasks = @project_task_group.project_tasks.order(:sequence)
  end

  private

    def project_task_group_params
      params.require(:project_task_group).permit(:project_template_id, :name, :active)
    end

    def load_project_templates
        @project_templates = ProjectTemplate.order('name ASC')
    end

    def load_root_templates
      @project_templates = ProjectTemplate.root_templates.active_templates.order('created_at DESC')
    end

end

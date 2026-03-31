class ApplicationController < ActionController::Base

  protect_from_forgery with: :null_session
  before_action :authenticate_user!,except: :internal_dashboard
  before_action :set_paper_trail_whodunnit
  layout 'stack/application'

  def projects_load_resource
    @plans = Plan.order('legal_plan_name ASC')
    @project_templates = ProjectTemplate.root_templates&.sort_by(&:name).collect{ |u| [ u.name, u.id]}
    @sub_categories = SubCategory.project_types&.sort_by(&:name)
  end

  def load_project_dropdowns
    @sub_categories = SubCategory.project_types&.sort_by(&:name)
    @plan_types = SubCategory.plan_types&.sort_by(&:name)
    @project_types = SubCategory.project_types&.sort_by(&:name)
  end

  def load_master_task_groups
    @master_task_groups = ProjectTaskGroup.where("active = ? and name <> ? and is_master_task_group= ?", true, "Group", true ).order(:sequence)
  end

  private

  rescue_from CanCan::AccessDenied do |exception|
   # render 'shared/flash'
    flash[:alert] =  'It seems you do not have permission to view this page.'
    respond_to do |format|
      format.html { redirect_to root_url}
    end
	end

  protected
  def after_sign_in_path_for(_)
    clients_path
  end

  def after_sign_out_path_for(_)
    master_template_path
  end

end

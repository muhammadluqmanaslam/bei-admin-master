module MasterTasksHelper

  def find_active_task(master_task_group)
    master_task_group.project_tasks.where(active: true).order(:sequence)
  end
#Group task group count 
  def total_active_task
    @master_task_group.project_tasks.where(active: true).count-2 if @master_task_group.present? && @master_task_group.project_tasks.present?
  end

#Group Task Group Plan Id and Legal Plan
  def group_task_group_not_scrollable
    @master_task_groups.select{|t| t.name == "Group"}&.first&.project_tasks.order(:sequence).select{|pt| ["Plan ID","Legal Plan Name"].include? pt.name }
  end

  def active_task(master_task_group)
    task_group = master_task_group.project_tasks.where(active: true).order(:sequence) if master_task_group.present? && master_task_group.project_tasks.present?
    task_group.where.not(:name =>["Plan ID","Legal Plan Name"]) if task_group.present?
  end

  def find_active_task_group(master_task_group)
    master_task_group.project_tasks.where(active: true).order(:sequence)
  end

  def find_total_active_tasks_scrollable(master_task_group)
    master_task_group.project_tasks.count
  end

  def find_total_groups_tasks(task)
    @n  = task.project_tasks.drop(2).length if task.present? && task.project_tasks.present?
  end

  def find_task_group(id)
    ProjectTaskGroup.find(id)
  end

end

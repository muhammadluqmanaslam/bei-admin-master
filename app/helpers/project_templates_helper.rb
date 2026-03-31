module ProjectTemplatesHelper

  def show_task_group?(project_task_group)
    if @project_template.name == "Master Template"
      return true
    else
      project_task_group.name == "Group" ? false : true
    end
  end
end

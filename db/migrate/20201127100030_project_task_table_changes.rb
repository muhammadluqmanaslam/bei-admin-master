class ProjectTaskTableChanges < ActiveRecord::Migration[6.0]
  def change
    add_reference :project_tasks, :project_task_group
    add_column :project_tasks, :time_code, :string
    add_column :project_tasks, :assigned_to, :string
    add_column :project_tasks, :review_step, :boolean
    add_column :project_tasks, :days_to_complete, :integer
    add_column :project_tasks, :worktray, :string

  end
end

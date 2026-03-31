class AddColumnsToProjectTasks < ActiveRecord::Migration[6.0]
  def change
    add_column :project_tasks, :completed_on, :date
    add_column :project_tasks, :overide_on, :date
    add_column :project_tasks, :status, :boolean, default: :false
    add_column :project_task_groups,:active,:boolean,default: :true
    add_column :project_task_groups,:is_master_task_group,:boolean,default: :false
    add_column :project_task_groups,:sequence,:integer
  end
end

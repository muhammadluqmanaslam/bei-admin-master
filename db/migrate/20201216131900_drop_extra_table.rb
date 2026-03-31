class DropExtraTable < ActiveRecord::Migration[6.0]
  def change
    drop_table :template_tasks
    drop_table :master_projects
    drop_table :master_tasks
    drop_table :master_task_groups
    drop_table :project_types
    drop_table :project_task_groups
  end
end

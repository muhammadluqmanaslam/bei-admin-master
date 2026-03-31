class AddTemplateTaskGroupTable < ActiveRecord::Migration[6.0]
  def change
    add_column :project_task_groups,:active,:boolean,default: :true
    add_column :project_task_groups,:is_master_task_group,:boolean,default: :false
  end
end

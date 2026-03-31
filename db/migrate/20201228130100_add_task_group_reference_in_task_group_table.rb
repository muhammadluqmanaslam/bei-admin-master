class AddTaskGroupReferenceInTaskGroupTable < ActiveRecord::Migration[6.0]
  def change
    add_column :project_task_groups,:master_task_group_reference,:integer
  end
end

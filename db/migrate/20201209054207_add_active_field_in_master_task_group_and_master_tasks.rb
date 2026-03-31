class AddActiveFieldInMasterTaskGroupAndMasterTasks < ActiveRecord::Migration[6.0]
  def change
    add_column :master_task_groups, :sequence,:integer
    add_column :master_tasks, :sequence,:integer
  end
end

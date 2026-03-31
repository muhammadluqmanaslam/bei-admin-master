class AddIsReferenceMasterTask < ActiveRecord::Migration[6.0]
  def change
    add_column :project_tasks,:master_task_reference,:integer
  end
end

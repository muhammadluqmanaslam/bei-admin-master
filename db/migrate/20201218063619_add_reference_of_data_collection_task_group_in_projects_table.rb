class AddReferenceOfDataCollectionTaskGroupInProjectsTable < ActiveRecord::Migration[6.0]
  def change
    add_column :projects, :data_collection_task_group,:integer
  end
end

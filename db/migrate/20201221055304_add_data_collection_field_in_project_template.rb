class AddDataCollectionFieldInProjectTemplate < ActiveRecord::Migration[6.0]
  def change
    add_column :project_templates, :include_census,:boolean,default: :false
    remove_column :projects,:data_collection,:boolean
    add_column :projects,:ready_for_approval,:boolean,default: :false
    add_column :project_templates, :data_collection_task_group,:integer
    remove_column :projects, :data_collection_task_group,:integer

  end
end

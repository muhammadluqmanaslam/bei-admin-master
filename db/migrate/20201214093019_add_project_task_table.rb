class AddProjectTaskTable < ActiveRecord::Migration[6.0]
  def up
    drop_table :project_tasks
  end
end

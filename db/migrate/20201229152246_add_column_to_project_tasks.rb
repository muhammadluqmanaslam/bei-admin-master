class AddColumnToProjectTasks < ActiveRecord::Migration[6.0]
  def change
    add_column :project_tasks, :value, :string
  end
end

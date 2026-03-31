class AddColumnToProjectTask < ActiveRecord::Migration[6.0]
  def change
    add_column :project_tasks, :confirmation_type, :string
  end
end

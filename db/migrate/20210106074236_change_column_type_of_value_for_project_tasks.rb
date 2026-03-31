class ChangeColumnTypeOfValueForProjectTasks < ActiveRecord::Migration[6.0]
  def change
    remove_column :project_tasks, :value
    add_column :project_tasks, :value, :json
  end
end

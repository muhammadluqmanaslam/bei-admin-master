class CreateProjectTaskGroups < ActiveRecord::Migration[6.0]
  def change
    create_table :project_task_groups do |t|
      t.string :name

      t.timestamps
    end
  end
end

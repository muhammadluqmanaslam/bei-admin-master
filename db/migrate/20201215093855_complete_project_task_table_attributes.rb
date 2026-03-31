class CompleteProjectTaskTableAttributes < ActiveRecord::Migration[6.0]
  def change
    create_table :project_tasks do |t|
      t.references :project_task_group
      t.string :name
      t.boolean :active,default: :true
      t.string :time_code
      t.string :assigned_to
      t.integer :days_to_complete
      t.boolean :review_step
      t.string :worktray
      t.references :bei_employee
      t.references :project_template
      t.integer :sequence
      t.timestamps
    end
  end
end

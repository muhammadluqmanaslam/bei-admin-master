class CreateMasterTasks < ActiveRecord::Migration[6.0]
  def change
    create_table :master_tasks do |t|
      t.references :master_task_group
      t.boolean :active,default: true
      t.string :task_name

      t.timestamps
    end
  end
end

class CreateMasterTaskGroups < ActiveRecord::Migration[6.0]
  def change
    create_table :master_task_groups do |t|
      t.string :name
      t.boolean :active,default: true
      t.timestamps
    end
  end
end

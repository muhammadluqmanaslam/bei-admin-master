class CreateEmployeeNotes < ActiveRecord::Migration[6.0]
  def change
    create_table :employee_notes do |t|
      t.string :ref_obj
      t.integer :ref_id
      t.string :created_by
      t.string :modified_by
      t.string :note

      t.timestamps
    end
  end
end

class CreateEmployeeMessages < ActiveRecord::Migration[6.0]
  def change
    create_table :employee_messages do |t|
      t.string :ref_obj
      t.integer :ref_id
      t.string :message
      t.string :modified_by
      t.string :received_by

      t.timestamps
    end
  end
end

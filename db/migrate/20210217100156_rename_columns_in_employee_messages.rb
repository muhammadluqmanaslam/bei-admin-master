class RenameColumnsInEmployeeMessages < ActiveRecord::Migration[6.0]
  def change
    change_table :employee_messages do |t|
      t.rename :modified_by, :sender
      t.rename :received_by, :receiver
    end
  end
end

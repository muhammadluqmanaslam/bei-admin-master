class ChangeColumnTypesInEmployeeMessages < ActiveRecord::Migration[6.0]
  def change
    EmployeeMessage.delete_all
    change_column :employee_messages, :sender,'integer USING CAST(sender AS integer)'
    change_column :employee_messages, :receiver,'integer USING CAST(receiver AS integer)'
  end
end

class ChangeColumnTypesInEmployeeNotes < ActiveRecord::Migration[6.0]
  def change
    EmployeeNote.delete_all
    change_column :employee_notes, :created_by,'integer USING CAST(created_by AS integer)'
    change_column :employee_notes, :modified_by,'integer USING CAST(created_by AS integer)'
  end
end

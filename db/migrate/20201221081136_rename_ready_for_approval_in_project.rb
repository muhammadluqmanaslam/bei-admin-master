class RenameReadyForApprovalInProject < ActiveRecord::Migration[6.0]
  def change
    rename_column :projects,:ready_for_approval,:ready_for_client
    add_column :clients,:email,:string
    add_reference :users,:client
    add_reference :users,:bei_employee
  end
end

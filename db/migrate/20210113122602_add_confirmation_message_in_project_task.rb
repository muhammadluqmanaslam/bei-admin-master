class AddConfirmationMessageInProjectTask < ActiveRecord::Migration[6.0]
  def change
    add_column :project_tasks,:confirmation_message, :string
  end
end

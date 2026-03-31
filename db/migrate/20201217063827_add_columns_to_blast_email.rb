class AddColumnsToBlastEmail < ActiveRecord::Migration[6.0]
  def change
    add_column :blast_emails, :created_by, :integer
    add_column :blast_emails, :updated_by, :integer
  end
end

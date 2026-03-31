class AddClientReferenceInContacts < ActiveRecord::Migration[6.0]
  def change
    add_reference :bei_contacts,:client
    remove_column :bei_contacts,:client
    remove_column :clients,:client_id
  end
end

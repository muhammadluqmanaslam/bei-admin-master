class AddMainContactCheckboxToContacts < ActiveRecord::Migration[6.0]
  def change
    add_column :bei_contacts, :main_contact, :boolean
  end
end

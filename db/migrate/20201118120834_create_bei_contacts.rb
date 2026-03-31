class CreateBeiContacts < ActiveRecord::Migration[6.0]
  def change
    create_table :bei_contacts do |t|
      t.string :prefix
      t.string :first_name
      t.string :middle_initial
      t.string :last_name
      t.string :suffix
      t.string :salutation
      t.string :client
      t.string :email
      t.string :profession
      t.string :communication_list

      t.timestamps
    end
  end
end

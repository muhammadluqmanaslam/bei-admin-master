class CreateBeiEmployees < ActiveRecord::Migration[6.0]
  def change
    create_table :bei_employees do |t|
      t.string :first_name
      t.string :middle_name
      t.string :last_name
      t.string :security_role
      t.string :email
      t.string :username
      t.boolean :create_helpdesk_account
      t.timestamps
    end
  end
end

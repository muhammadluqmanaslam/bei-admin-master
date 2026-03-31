class CreateClients < ActiveRecord::Migration[6.0]
  def change
    create_table :clients do |t|
      t.string :client_name
      t.string :website_url
      t.string :client_id
      t.string :status
      t.string :category
      t.string :search_text

      t.timestamps
    end
  end
end

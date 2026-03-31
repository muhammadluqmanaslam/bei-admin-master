class DropDownnCategory < ActiveRecord::Migration[6.0]
  def change
    create_table :dropdown_categories do |t|
      t.references :category
      t.string :name
      t.integer :sequence

      t.timestamps
    end
  end
end

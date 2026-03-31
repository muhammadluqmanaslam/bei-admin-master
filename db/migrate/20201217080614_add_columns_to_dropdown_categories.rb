class AddColumnsToDropdownCategories < ActiveRecord::Migration[6.0]
  def change
    add_column :dropdown_categories, :editable, :boolean, default: true
    add_column :dropdown_categories, :active, :boolean, default: true
  end
end

class AddNameFieldInProjectTemplate < ActiveRecord::Migration[6.0]
  def change
    add_column :project_templates, :name, :string
    add_column :project_templates, :description, :string
  end
end

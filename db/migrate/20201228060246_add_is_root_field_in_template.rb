class AddIsRootFieldInTemplate < ActiveRecord::Migration[6.0]
  def change
    add_column :project_templates,:is_root, :boolean, default: :true
  end
end

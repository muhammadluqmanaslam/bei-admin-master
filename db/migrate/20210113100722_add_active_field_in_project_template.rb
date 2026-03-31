class AddActiveFieldInProjectTemplate < ActiveRecord::Migration[6.0]
  def change
    add_column :project_templates,:active, :boolean, default: :true
  end
end

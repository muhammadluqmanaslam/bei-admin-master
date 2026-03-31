class AddProjectTypeMappingFieldInProjectTemplate < ActiveRecord::Migration[6.0]
  def change
    add_column :project_templates,:project_type_mappings,:json
    add_reference :project_templates,:project_type
    remove_column :project_templates,:template_type,:string
  end
end

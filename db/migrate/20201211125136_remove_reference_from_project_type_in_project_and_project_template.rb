class RemoveReferenceFromProjectTypeInProjectAndProjectTemplate < ActiveRecord::Migration[6.0]
  def change
    remove_reference :project_templates,:project_type
    add_column :project_templates,:project_type,:string

  end
end

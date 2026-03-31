class ChangesInProjectTemplate < ActiveRecord::Migration[6.0]
  def change
    add_column :project_templates, :template_type, :string
    remove_reference :project_templates,:project
    remove_column :project_templates, :start_date
    remove_column :project_templates, :external_deadline
    remove_column :project_templates, :require_web_collection
  end
end

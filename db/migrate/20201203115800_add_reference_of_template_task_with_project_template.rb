class AddReferenceOfTemplateTaskWithProjectTemplate < ActiveRecord::Migration[6.0]
  def change
    add_reference :template_tasks,:project_template
  end
end

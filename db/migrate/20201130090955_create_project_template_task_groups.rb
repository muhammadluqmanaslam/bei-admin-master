class CreateProjectTemplateTaskGroups < ActiveRecord::Migration[6.0]
  def change
    create_table :project_template_task_groups do |t|
      t.references :project_template
      t.string :name

      t.timestamps
    end
  end
end

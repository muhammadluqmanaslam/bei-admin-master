class CreateTemplateTasks < ActiveRecord::Migration[6.0]
  def change
    create_table :template_tasks do |t|
      t.string :name
      t.references :project_task_group

      t.timestamps
    end
  end
end

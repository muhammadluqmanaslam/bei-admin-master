class AddSequenceFieldInProjectTemplateTask < ActiveRecord::Migration[6.0]
  def change
    add_column :project_task_groups,:sequence,:integer
  end
end

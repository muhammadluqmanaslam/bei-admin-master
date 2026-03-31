class AddTimeCodeWorktrayFieldsInTemplateTasks < ActiveRecord::Migration[6.0]
  def change
    add_column :template_tasks,:time_code,:string
    add_column :template_tasks,:assigned_to,:string
    add_column :template_tasks, :review_step, :boolean
    add_column :template_tasks, :days_to_complete, :integer
    add_column :template_tasks, :worktray, :string
  end
end

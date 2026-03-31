class RenameTableTaskGroup < ActiveRecord::Migration[6.0]
  def change
  #  remove_reference :project_tasks,:project_template_task_group
    rename_table :project_template_task_groups,:project_task_groups
    rename_table :dropdown_categories,:sub_categories
   # add_reference :project_tasks,:project_task_group
    change_column :project_templates,:project_type,'integer USING CAST(project_type AS integer)'

  end
end

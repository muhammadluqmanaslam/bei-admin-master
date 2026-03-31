class RenameWorktrayWithWorkqueue < ActiveRecord::Migration[6.0]
  def change
    rename_column :project_tasks,:worktray,:workqueue
  end
end

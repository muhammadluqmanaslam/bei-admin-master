class PassDefaultValueForReviewStep < ActiveRecord::Migration[6.0]
  def change
    change_column :project_tasks, :review_step, :boolean, default: :false
  end
end

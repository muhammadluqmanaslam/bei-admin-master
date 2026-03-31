class ProjectTemplate < ApplicationRecord
  validates :name, presence: true
  has_many :projects, dependent: :destroy
  has_many :project_task_groups, dependent: :destroy
  has_many :project_tasks, dependent: :destroy
  validates :project_type, presence: true
  has_paper_trail

  scope :active_templates, -> { where(active: true) }
  scope :root_templates, -> { where(is_root: true) }

end

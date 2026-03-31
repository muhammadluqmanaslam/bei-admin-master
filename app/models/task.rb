class Task < ApplicationRecord
  belongs_to :task_group,optional: :true
  has_many :notes, dependent: :destroy
  belongs_to :client
  has_paper_trail
end

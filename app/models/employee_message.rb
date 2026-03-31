class EmployeeMessage < ApplicationRecord
  validates :receiver, presence: true
  belongs_to :user, foreign_key: :sender, primary_key: :id, class_name: 'User'
  belongs_to :bei_employee, foreign_key: :receiver, primary_key: :id, class_name: 'BeiEmployee'
end

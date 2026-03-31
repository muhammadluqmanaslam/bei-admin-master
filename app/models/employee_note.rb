class EmployeeNote < ApplicationRecord
  belongs_to :user, foreign_key: :created_by, primary_key: :id, class_name: 'User'
end

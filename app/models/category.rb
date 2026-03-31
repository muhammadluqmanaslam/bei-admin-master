class Category < ApplicationRecord
  validates :category_type, presence: true
  has_many :sub_categories, dependent: :destroy
end

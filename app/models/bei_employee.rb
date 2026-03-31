class BeiEmployee < ApplicationRecord
  validates :first_name, :last_name, :email, :username, presence: true
  validates :email,:username, uniqueness: true
  has_one :user, dependent: :destroy
end

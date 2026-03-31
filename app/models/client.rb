class Client < ApplicationRecord
  validates :name, :status, presence: true
  validates :email, uniqueness: { case_sensitive: false }
  has_many :plans , dependent: :destroy
  has_many :tasks, dependent: :destroy
  has_one :user, dependent: :destroy
  has_many :bei_contacts, dependent: :destroy
  acts_as_paranoid
  has_paper_trail
end

class ContactNumber < ApplicationRecord
  belongs_to :general, optional:true
  has_paper_trail
end

class AddressMapping < ApplicationRecord
  belongs_to :address
  belongs_to :address_type, optional: true
  has_paper_trail
end

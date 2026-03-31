class BeiContact < ApplicationRecord
  validates :first_name, :last_name, presence: true
  belongs_to :client
  validate :main_contact_exist
  has_paper_trail

  def main_contact_exist
    if client_id.present? && main_contact == true
      main_contact_already_exist = BeiContact.where("client_id = ? ", client_id).pluck("main_contact")
      errors.add(:main_contact, 'already present.') if main_contact_already_exist.include?(main_contact)
    end
  end

end

class Family < ApplicationRecord
	validates :name, :relationship, :related_to, presence: true
	has_paper_trail
end

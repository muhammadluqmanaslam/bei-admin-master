class QuestionaireAnswer < ApplicationRecord
  belongs_to :question_type
  belongs_to :task
  has_paper_trail  on: [:update, :create]
end

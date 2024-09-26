class Submission < ApplicationRecord
  validates :choices, presence: true

  belongs_to :question
  belongs_to :user

  has_and_belongs_to_many :choices
  after_create :update_questions_attempts

  def correct?
    choices.where(score: 1).any?
  end

  def update_questions_attempts
    Question.transaction do
      question.update_attempts
      raise ActiveRecord::Rollback unless question.valid?
    end
  end
end

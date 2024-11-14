class Submission < ApplicationRecord
  validates :choices, presence: true

  belongs_to :question
  belongs_to :user

  has_and_belongs_to_many :choices
  after_create :update_questions_attempts
  after_create :calculate_experience_points

  def duration
    (created_at - started_at).to_i
  end

  def correct?
    choices.where(score: 1).any?
  end

  def update_questions_attempts
    Question.transaction do
      question.update_attempts
    end
  end

  def calculate_experience_points
    QuestionExperienceGain.create_when_submitted(self) if self.correct?
  end
end

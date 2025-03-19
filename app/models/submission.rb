class Submission < ApplicationRecord
  attr_accessor :started_at
  validates :choices, presence: true

  belongs_to :question
  belongs_to :user

  has_and_belongs_to_many :choices
  before_validation :calculate_duration
  after_create :update_questions_attempts
  after_create :calculate_experience_points
  after_create :update_challenges_progresses

  def calculate_duration
    return if started_at.nil?

    parsed_started_at = Time.parse(started_at)
    self.duration = (Time.current - parsed_started_at).to_i
  end

  def correct?
    choices.where(score: 1).any?
  end

  def subject
    question = Question.find(self.question_id)
    subject = question.tags.find_by(key: "subject")&.value

    subject
  end

  def update_questions_attempts
    Question.transaction do
      question.update_attempts
    end
  end

  def calculate_experience_points
    QuestionExperienceGain.create_when_submitted(self) if self.correct?
  end

  def update_challenges_progresses
    challenges = self.user.challenges.daily

    challenges.each do |challenge|
      challenge.update_progress(self.id)
    end
  end
end

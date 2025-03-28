class Submission < ApplicationRecord
  attr_accessor :started_at
  validates :choices, presence: true

  belongs_to :question
  belongs_to :user

  has_and_belongs_to_many :choices
  before_validation :calculate_duration
  after_create :update_questions_attempts
  after_create :calculate_experience_points
  after_commit :check_achievements, on: :create

  scope :correct, -> { joins(:choices).where(choices: { score: 1 }) }

  scope :incorrect, -> { joins(:choices).where(choices: { score: 0 }) }

  scope :reviewed, -> { joins(:choices).where(choices: { score: 1 }).where(
      <<-SQL
        EXISTS (
          SELECT 1
          FROM submissions AS previous_submission
          JOIN choices_submissions AS cs ON cs.submission_id = previous_submission.id
          JOIN choices AS wrong_choices ON wrong_choices.id = cs.choice_id
          WHERE previous_submission.user_id = submissions.user_id
            AND previous_submission.question_id = submissions.question_id
            AND wrong_choices.score = 0
            AND previous_submission.created_at < submissions.created_at
        )
      SQL
      ) }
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
<<<<<<< HEAD
    question = Question.find(self.question_id)
    subject = question.tags.find_by(key: "subject")&.value
=======
    subject = Tag.where(question_id: self.question_id).find_by(key: "subject")&.value
>>>>>>> 2b936d06a826550f02137b6823c552e97ea0c0b1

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

<<<<<<< HEAD
  def update_challenges_progresses
    challenges = self.user.challenges.daily

    challenges.each do |challenge|
      challenge.update_progress(self.id)
    end
  end

=======
>>>>>>> 2b936d06a826550f02137b6823c552e97ea0c0b1
  def reviewed?
    previous_submission = Submission
    .where(user_id: user_id, question_id: question_id)
    .where("submissions.created_at < ?", created_at)
    .order("submissions.created_at DESC")
    .limit(1)

<<<<<<< HEAD
  previous_submission.joins(:choices).where("choices.score = 0").exists?
=======
    previous_submission.joins(:choices).where("choices.score = 0").exists?
  end

  private

  def check_achievements
    AchievementService.new(self).call
  end

  def update_challenges_progresses
    challenges = self.user.challenges.daily

    challenges.each do |challenge|
      challenge.update_progress(self.id)
    end
>>>>>>> 2b936d06a826550f02137b6823c552e97ea0c0b1
  end
end

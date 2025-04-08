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

  def calculate_duration
    return if started_at.nil?

    parsed_started_at = Time.parse(started_at)
    self.duration = (Time.current - parsed_started_at).to_i
  end

  def correct?
    choices.where(score: 1).any?
  end

  def subjects
    question = Question.find_by(id: self.question_id)
    subject = question&.tags&.where(key: "subject")&.pluck(:value)
    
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

  def reviewed?
    previous_submission = Submission
    .where(user_id: user_id, question_id: question_id)
    .where("submissions.created_at < ?", created_at)
    .order("submissions.created_at DESC")
    .first

    return false if previous_submission.nil?

    !previous_submission.correct?
  end

  private

  def update_challenges_progresses
    challenges = self.user.challenges.daily
    challenges_status = challenges.map {|challenge| challenge.completed?}

    challenges.each do |challenge|
      challenge.update_progress(self.id)
    end

    challenges_new_status = challenges.map {|challenge| challenge.completed?}

    if challenges_status != challenges_new_status
      completed_challenges_count = completed_challenges_count = challenges_new_status.count(true)

      case completed_challenges_count
      when 1, 2
        Turbo::StreamsChannel.broadcast_append_later_to("notifications_#{user_id}", target: "notification_modal", partial: "users/challenges/progress_modal")
      when 3
        Turbo::StreamsChannel.broadcast_append_later_to("notifications_#{user_id}", target: "notification_modal", partial: "users/challenges/reward_modal")
      end
    end

    if challenges.all?(&:completed?)  
      user.update!(total_experience: user.total_experience + 100)
    end
  end
end

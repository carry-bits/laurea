class CorrectPerAcceptanceRateChallenge < Challenge
  validates :min_acceptance_rate, :max_acceptance_rate, presence: true
  validates :min_acceptance_rate, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 99 }
  validates :max_acceptance_rate, numericality: { greater_than_or_equal_to: 1, less_than_or_equal_to: 100 }
  validate :max_is_greater_than_min

  def update_progress(submission_id)
    return if self.completed?

    challenge_progress = self.progress
    submission = Submission.find(submission_id)
    question = Question.find(submission.question_id)
    question_acceptance_rate = calculate_previous_acceptance_rate(question, submission)

    if question_acceptance_rate >= self.min_acceptance_rate && question_acceptance_rate <= self.max_acceptance_rate && submission.correct?
      challenge_progress.update!(done: [ challenge_progress.done + 1, self.goal ].min)
    end
  end

  def description
    I18n.t("challenges.descriptions.correct_per_acceptance_rate", goal: self.goal, max_acceptance_rate: self.max_acceptance_rate)
  end

  def calculate_previous_acceptance_rate(question, submission)
    if submission.correct?
      previous_correct_attempts = question.correct_attempts - 1
    else
      previous_correct_attempts = question.correct_attempts
    end

    previous_total_attempts = question.total_attempts - 1

    return 0 if previous_total_attempts == 0

    (previous_correct_attempts / previous_total_attempts) * 100
  end

  def max_is_greater_than_min
    return if min_acceptance_rate.nil? || max_acceptance_rate.nil?

    if self.min_acceptance_rate >= self.max_acceptance_rate
      errors.add(:max_acceptance_rate, :must_be_greater_than_min)
    end
  end

  def self.create_for(user_id, date)
    random_goal = rand(3..8)
    random_max_acceptance_rate = rand(30..80)

    self.create!(user_id: user_id, date: date, goal: random_goal, min_acceptance_rate: 0, max_acceptance_rate: random_max_acceptance_rate)
  end
end

class CorrectPerAcceptanceRateChallenge < Challenge
  validates :min_acceptance_rate, :max_acceptance_rate, presence: true
  validates :min_acceptance_rate, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 99 }
  validates :max_acceptance_rate, numericality: { greater_than_or_equal_to: 1, less_than_or_equal_to: 100 }
  validate :max_is_greater_than_min

  def update_progress(submission_id)
    return if self.completed?

    challenge_progress = ChallengeProgress.find_or_create_by(challenge_id: self.id) do |cp|
      cp.done = 0
    end
    submission = Submission.find(submission_id)
    question = Question.find(submission.question_id)
    question_acceptance_rate = calculate_previous_acceptance_rate(question, submission)

    if question_acceptance_rate >= self.min_acceptance_rate && question_acceptance_rate <= self.max_acceptance_rate && submission.correct?
      challenge_progress.done += 1

      challenge_progress.save!
    end
  end

  def description
    "Resolva #{self.goal} questões com taxa de acerto com menos de #{self.max_acceptance_rate}%"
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
    # p "oi", self.errors.full_messages
  end
end

class CorrectPerAcceptanceRateChallenge < Challenge
  validates :min_acceptance_rate, :max_acceptance_rate, presence: true

  def self.update_progress
    challenge_progress = ChallengeProgress.find_by(challenge_id: self.id)
    submission = Submission.find(submission_id)
    question_acceptance_rate = Question.find(submission.question_id).acceptance_rate

    if question_acceptance_rate > self.min_acceptance_rate && question_acceptance_rate < self.max_acceptance_rate && submission.correct?
      challenge_progress.done += 1
    end
  end
end

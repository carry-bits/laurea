class CorrectPerAcceptanceRateChallenge < Challenge
  validates :min_acceptance_rate, :max_acceptance_rate, presence: true
  # add logica pra min_acceptance e max_acceptance

  def update_progress(submission_id)
    return if self.completed?

    challenge_progress = ChallengeProgress.find_or_create_by(challenge_id: self.id) do |cp|
      cp.done = 0
    end
    submission = Submission.find(submission_id)
    question_acceptance_rate = Question.find(submission.question_id).acceptance_rate

    p "👌👌👌👌👌👌👌👌👌👌", question_acceptance_rate

    if question_acceptance_rate >= self.min_acceptance_rate && question_acceptance_rate <= self.max_acceptance_rate && submission.correct?
      challenge_progress.done += 1

      challenge_progress.save!
    end
  end

  def description
    "Resolva #{self.goal} questões com taxa de acerto com menos de #{self.max_acceptance_rate}%"
  end
end

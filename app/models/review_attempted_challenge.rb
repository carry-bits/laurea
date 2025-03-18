class ReviewAttemptedChallenge < Challenge
  def self.validation(submission_id)
    challenge_progress = ChallengeProgress.find_by(challenge_id: self.id)
    submission = Submission.find(submission_id)

    if submission.reviewed? # método .reviewed na pr da pri - ver se ele considera a ultima submissao
        challenge_progress.value += 1
    end
  end
end

class CorrectSubmissionChallenge < Challenge
  def update_progress(submission_id)
    return if self.completed?

    challenge_progress = ChallengeProgress.find_or_create_by(challenge_id: self.id) do |cp|
      cp.done = 0
    end

    submission = Submission.find(submission_id)

    if submission.correct?
      challenge_progress.done += 1

      challenge_progress.save!
    end
  end

  def description
    I18n.t("challenges.descriptions.correct_submission", goal: self.goal)
  end
end

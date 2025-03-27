class ReviewAttemptedChallenge < Challenge
  def update_progress(submission_id)
    return if self.completed?

    challenge_progress = self.progress

    submission = Submission.find(submission_id)

    if submission.reviewed? && submission.correct?
      challenge_progress.update!(done: [ challenge_progress.done + 1, self.goal ].min)
    end
  end

  def description
    I18n.t("challenges.descriptions.review_attempted", goal: self.goal)
  end
end

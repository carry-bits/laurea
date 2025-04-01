class ReviewAttemptedChallenge < Challenge
  def update_progress(submission_id)
    return if self.completed?

    submission = Submission.find(submission_id)

    if submission.reviewed? && submission.correct?
      self.progress.update!(done: [ self.progress.done + 1, self.goal ].min)
    end
  end

  def description
    I18n.t("challenges.descriptions.review_attempted", goal: self.goal)
  end

  def image
    "challenge_performance_image.svg"
  end
end

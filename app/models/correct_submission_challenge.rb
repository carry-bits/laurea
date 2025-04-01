class CorrectSubmissionChallenge < Challenge
  def update_progress(submission_id)
    return if self.completed?

    submission = Submission.find(submission_id)

    if submission.correct?
      self.progress.update!(done: [ self.progress.done + 1, self.goal ].min)
    end
  end

  def description
    I18n.t("challenges.descriptions.correct_submission", goal: self.goal)
  end

  def image
    "challenge_quality_image.svg"
  end
end

class ReviewAttemptedChallenge < Challenge
  def update_progress(submission_id)
    return if self.completed?

    challenge_progress = self.progress

    submission = Submission.find(submission_id)

    if submission.reviewed?
      challenge_progress.done += 1

      challenge_progress.save!
    end
  end

  def description
    I18n.t("challenges.descriptions.review_attempted", goal: self.goal)
  end
end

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

  def self.create_for(user_id, date)
    random_goal = rand(3..8)

    self.create!(user_id: user_id, date: date, goal: random_goal)
  end
end

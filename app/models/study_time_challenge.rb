class StudyTimeChallenge < Challenge
  def update_progress(submission_id)
    return if self.completed?

    submission = Submission.find(submission_id)

    if self.progress.duration == nil
      self.progress.duration = submission.duration
    else
      time_passed = (Time.now - self.progress.updated_at).floor
      self.progress.duration += time_passed
    end

    challenge_progress_in_minutes = self.progress.duration / 60
    self.progress.update!(done: [ challenge_progress_in_minutes, self.goal ].min)
  end

  def description
    I18n.t("challenges.descriptions.study_time", goal: self.goal)
  end

  def self.create_for(user_id, date)
    random_goal = rand(5..25)

    self.create!(user_id: user_id, date: date, goal: random_goal)
  end
end

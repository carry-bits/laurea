class StudyTimeChallenge < Challenge
  def update_progress(submission_id)
    return if self.completed?

    challenge_progress = self.progress

    submission = Submission.find(submission_id)

    if challenge_progress.duration == nil
      challenge_progress.duration = submission.duration
    else
      time_passed = (Time.now - challenge_progress.updated_at).floor
      challenge_progress.duration += time_passed
    end

    challenge_progress_in_minutes = challenge_progress.duration / 60
    challenge_progress.update!(done: [ challenge_progress_in_minutes, self.goal ].min)
  end

  def description
    I18n.t("challenges.descriptions.study_time", goal: self.goal)
  end

  def self.create_for(user_id, date)
    random_goal = rand(5..25)

    self.create!(user_id: user_id, date: date, goal: random_goal)
  end
end

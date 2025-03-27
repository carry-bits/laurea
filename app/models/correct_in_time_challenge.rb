class CorrectInTimeChallenge < Challenge
  validates :time_limit, presence: true

  def update_progress(submission_id)
    return if self.completed?

    submission = Submission.find(submission_id)

    if self.progress.done == 0
      self.progress.duration = submission.duration
    else
      self.progress.duration += (Time.now - self.progress.updated_at).to_i
    end

    if self.progress.duration <= self.time_limit && submission.correct?
      self.progress.done = [ self.progress.done + 1, self.goal ].min
    elsif self.progress.duration > self.time_limit && submission.correct?
      self.progress.duration = submission.duration
      self.progress.done = 1
    elsif self.progress.duration > self.time_limit
      self.progress.duration = 0
      self.progress.done = 0
    end

    self.progress.save!
  end

  def description
    time_in_minutes = self.time_limit / 60
    I18n.t("challenges.descriptions.correct_in_time", goal: self.goal, time_limit: time_in_minutes)
  end

  def self.create_for(user_id, date)
    goal = rand(3..8)
    time_limit = goal * 180

    self.create!(user_id: user_id, date: date, goal: goal, time_limit: time_limit)
  end
end

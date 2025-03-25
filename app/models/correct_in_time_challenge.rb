class CorrectInTimeChallenge < Challenge
  validates :time_limit, presence: true

  def update_progress(submission_id)
    return if self.completed?

    submission = Submission.find(submission_id)
    challenge_progress = self.progress

    if challenge_progress.done == 0
      challenge_progress.duration = submission.duration
    else
      challenge_progress.duration += (Time.now - challenge_progress.updated_at).to_i
    end

    if challenge_progress.duration <= self.time_limit && submission.correct?
      challenge_progress.done = [ challenge_progress.done + 1, self.goal ].min
    elsif challenge_progress.duration > self.time_limit && submission.correct?
      challenge_progress.duration = submission.duration
      challenge_progress.done = 1
    elsif challenge_progress.duration > self.time_limit
      challenge_progress.duration = 0
      challenge_progress.done = 0
    end

    challenge_progress.save!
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

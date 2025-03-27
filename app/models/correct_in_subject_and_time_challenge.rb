class CorrectInSubjectAndTimeChallenge < Challenge
  validates :subject, :time_limit, presence: true

  def update_progress(submission_id)
    return if self.completed?

    submission = Submission.find(submission_id)

    update_duration(submission)
    update_done_count(submission)

    self.progress.save!
  end

  def description
    time_in_minutes = time_limit / 60
    I18n.t("challenges.descriptions.correct_in_subject_and_time", goal: self.goal, subject: I18n.t("subjects.#{self.subject}"), time_limit: time_in_minutes)
  end

  def update_duration(submission)
    if self.progress.done.zero?
      self.progress.duration = submission.duration
    else
      self.progress.duration += (Time.now - self.progress.updated_at).to_i
    end
  end

  def update_done_count(submission)
    if self.progress.duration <= self.time_limit && submission.subject == self.subject && submission.correct?
      self.progress.done = [ self.progress.done + 1, self.goal ].min
    elsif self.progress.duration > self.time_limit && submission.subject == self.subject && submission.correct?
      self.progress.duration = submission.duration
      self.progress.done = 1
    elsif self.progress.duration > self.time_limit
      self.progress.duration = 0
      self.progress.done = 0
    end
  end

  def self.create_for(user_id, date)
    random_subject = Challenge.subjects.keys.sample
    goal = rand(3..8)
    time_limit = goal * 180

    self.create!(user_id: user_id, date: date, subject: random_subject, goal: goal, time_limit: time_limit)
  end
end

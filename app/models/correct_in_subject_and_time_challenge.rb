class CorrectInSubjectAndTimeChallenge < Challenge
  validates :subject, :time_limit, presence: true

  def update_progress(submission_id)
    return if self.completed?

    submission = Submission.find(submission_id)
    challenge_progress = self.progress

    update_duration(challenge_progress, submission)
    update_done_count(challenge_progress, submission)

    challenge_progress.save!
  end

  def description
    time_in_minutes = time_limit / 60
    I18n.t("challenges.descriptions.correct_in_subject_and_time", goal: self.goal, subject: I18n.t("subjects.#{self.subject}"), time_limit: time_in_minutes)
  end

  def update_duration(challenge_progress, submission)
    if challenge_progress.done.zero?
      challenge_progress.duration = submission.duration
    else
      challenge_progress.duration += (Time.now - challenge_progress.updated_at).to_i
    end
  end

  def update_done_count(challenge_progress, submission)
    if challenge_progress.duration <= self.time_limit && submission.subject == self.subject && submission.correct?
      challenge_progress.done = [ challenge_progress.done + 1, self.goal ].min
    elsif challenge_progress.duration > self.time_limit && submission.subject == self.subject && submission.correct?
      challenge_progress.duration = submission.duration
      challenge_progress.done = 1
    elsif challenge_progress.duration > self.time_limit
      challenge_progress.duration = 0
      challenge_progress.done = 0
    end
  end

  def self.create_for(user_id, date)
    random_subject = Challenge.subjects.keys.sample
    goal = rand(3..8)
    time_limit = goal * 180

    self.create!(user_id: user_id, date: date, subject: random_subject, goal: goal, time_limit: time_limit)
  end
end

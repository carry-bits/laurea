class CorrectInSubjectAndTimeChallenge < Challenge
  validates :subject, :time_limit, presence: true

  def update_progress(submission_id)
    return if self.completed?

    submission = Submission.find(submission_id)
    challenge_progress = ChallengeProgress.find_or_create_by(challenge_id: self.id) do |cp|
      cp.done = 0
      cp.duration = 0
    end

    if challenge_progress.done == 0
      challenge_progress.duration = submission.duration
    else
      challenge_progress.duration += (Time.now - challenge_progress.updated_at).to_i
    end

    if challenge_progress.duration <= self.time_limit && submission.subject == self.subject && submission.correct?
      challenge_progress.done += 1

      challenge_progress.save!
    elsif challenge_progress.duration > self.time_limit
      challenge_progress.duration = submission.duration
      challenge_progress.done = 1
      challenge_progress.save!
    end
  end

  def description
    "Resolva #{self.goal} questões de #{I18n.t("subjects.#{self.subject}")} em #{self.time_limit/60} minutos."
  end
end

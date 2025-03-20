class StudyTimeChallenge < Challenge
  def update_progress(submission_id)
    return if self.completed?

    challenge_progress = ChallengeProgress.find_or_create_by(challenge_id: self.id) do |cp|
      cp.done = 0
      cp.duration = 0
    end
    submission = Submission.find(submission_id)

    if challenge.duration == 0 && challenge_progress.done == 0
      challenge_progress.duration = submission.duration
    else
      challenge_progress.duration += (Time.now - challenge_progress.updated_at).to_i
    end

    if challenge_progress.duration <= self.time_limit && submission.correct?
      challenge_progress.done += 1

      challenge_progress.save!
    elsif challenge_progress.duration > self.time_limit
      challenge_progress.duration = submission.duration
      challenge_progress.done = 1
      challenge_progress.save!
    end
  end

  def description
    goal_in_minutes = self.goal/60

    "Estude por #{goal_in_minutes} minutos."
  end
end

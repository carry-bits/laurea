class StudyTimeChallenge < Challenge
  def update_progress(submission_id)
    return if self.completed?

    challenge_progress = ChallengeProgress.find_or_create_by(challenge_id: self.id) do |cp|
      cp.done = 0
      cp.duration = 0
    end
    submission = Submission.find(submission_id)

    if challenge_progress.duration == 0 && challenge_progress.done == 0
      challenge_progress.duration = submission.duration
    else
      time_passed = (Time.now - challenge_progress.updated_at).floor
      challenge_progress.duration += time_passed
    end

    challenge_progress_in_minutes = challenge_progress.duration / 60

    challenge_progress.done = challenge_progress_in_minutes
    challenge_progress.save!
  end

  def description
    I18n.t("challenges.descriptions.study_time", goal: self.goal)
  end
end

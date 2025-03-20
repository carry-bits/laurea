class ExperienceGainChallenge < Challenge
  def self.update_progress(submission_id)
    challenge_progress = ChallengeProgress.find_by(challenge_id: self.id)
    initial_xp = challenge_progress.initial_xp
    current_xp = self.user.total_experience
    xp_gained = current_xp - initial_xp

    challenge_progress.done = xp_gained
  end
end

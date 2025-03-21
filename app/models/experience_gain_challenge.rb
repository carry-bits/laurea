class ExperienceGainChallenge < Challenge
  after_create :initialize_progress

  def update_progress(submission_id)
    return if self.completed?

    challenge_progress = ChallengeProgress.find_by(challenge_id: self.id)

    initial_xp = challenge_progress.initial_xp
    current_xp = self.user.total_experience
    xp_gained = current_xp - initial_xp

    challenge_progress.done = xp_gained > self.goal ? self.goal : xp_gained

    challenge_progress.save!
  end

  def initialize_progress
    ChallengeProgress.create!(
      challenge_id: self.id,
      initial_xp: self.user.total_experience,
      done: 0
    )
  end

  def description
    I18n.t("challenges.descriptions.experience_gain", goal: self.goal)
  end
end

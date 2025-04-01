class ExperienceGainChallenge < Challenge
  def update_progress(submission_id)
    return if self.completed?

    initial_xp = self.progress.initial_xp
    current_xp = self.user.total_experience
    xp_gained = current_xp - initial_xp

    self.progress.update!(done: [ xp_gained, self.goal ].min)
  end

  def description
    I18n.t("challenges.descriptions.experience_gain", goal: self.goal)
  end

  def image
    "challenge_performance_image.svg"
  end
end

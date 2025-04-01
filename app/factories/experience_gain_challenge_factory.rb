class ExperienceGainChallengeFactory < ChallengeFactory
  def self.create_challenge(user_id, date)
    ExperienceGainChallenge.create!(
      user_id: user_id,
      date: date,
      goal: rand(90..240),
    )
  end
end

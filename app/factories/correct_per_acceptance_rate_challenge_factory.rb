class CorrectPerAcceptanceRateChallengeFactory < ChallengeFactory
  def self.create_challenge(user_id, date)
    CorrectPerAcceptanceRateChallenge.create!(
      user_id: user_id,
      date: date,
      goal: rand(3..8),
      min_acceptance_rate: 0,
      max_acceptance_rate: rand(30..80)
    )
  end
end

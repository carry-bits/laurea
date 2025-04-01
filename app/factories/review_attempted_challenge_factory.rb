class ReviewAttemptedChallengeFactory < ChallengeFactory
  def self.create_challenge(user_id, date)
    ReviewAttemptedChallenge.create!(
      user_id: user_id,
      date: date,
      goal: rand(3..8),
    )
  end
end

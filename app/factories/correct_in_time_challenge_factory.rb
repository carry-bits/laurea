class CorrectInTimeChallengeFactory < ChallengeFactory
  def self.create_challenge(user_id, date)
    goal = rand(3..8)
    CorrectInTimeChallenge.create!(
      user_id: user_id,
      date: date,
      goal: goal,
      time_limit: goal * 180
    )
  end
end

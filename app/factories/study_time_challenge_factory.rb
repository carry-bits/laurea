class StudyTimeChallengeFactory < ChallengeFactory
  def self.create_challenge(user_id, date)
    StudyTimeChallenge.create!(
      user_id: user_id,
      date: date,
      goal: rand(9..20),
    )
  end
end

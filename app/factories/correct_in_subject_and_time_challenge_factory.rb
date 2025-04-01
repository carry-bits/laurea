class CorrectInSubjectAndTimeChallengeFactory < ChallengeFactory
  def self.create_challenge(user_id, date)
    goal = rand(3..8)
    CorrectInSubjectAndTimeChallenge.create!(
      user_id: user_id,
      date: date,
      subject: Challenge.subjects.keys.sample,
      goal: goal,
      time_limit: goal * 180
    )
  end
end

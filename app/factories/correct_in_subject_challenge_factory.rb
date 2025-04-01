class CorrectInSubjectChallengeFactory < ChallengeFactory
  def self.create_challenge(user_id, date)
    CorrectInSubjectChallenge.create!(
      user_id: user_id,
      date: date,
      subject: Challenge.subjects.keys.sample,
      goal: rand(3..8)
    )
  end
end

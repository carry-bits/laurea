CorrectSubmissionChallenge.create!(user_id: 1, date: Date.today, goal: 5)
CorrectInSubjectChallenge.create!(user_id: 1, date: Date.today, goal: 3, subject: 4)
CorrectInSubjectAndTimeChallenge.create!(user_id: 1, date: Date.today, goal: 3, subject: 8, time_limit: 180)
CorrectInTimeChallenge.create!(user_id: 1, date: Date.today, goal: 4, time_limit: 240)
CorrectPerAcceptanceRateChallenge.create!(user_id: 2, date: Date.today, goal: 3, min_acceptance_rate: 0, max_acceptance_rate: 50)
ReviewAttemptedChallenge.create!(user_id: 2, date: Date.today, goal: 3)
ExperienceGainChallenge.create!(user_id: 2, date: Date.today, goal: 200)
StudyTimeChallenge.create!(user_id: 2, date: Date.today, goal: 15)

p "Created #{Challenge.count} challenges"

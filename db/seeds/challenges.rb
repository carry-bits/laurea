ChallengeCreatorService.new(CorrectSubmissionChallenge, 1, Date.today).call
ChallengeCreatorService.new(CorrectInSubjectChallenge, 2, Date.today).call
ChallengeCreatorService.new(CorrectInSubjectAndTimeChallenge, 1, Date.today).call
ChallengeCreatorService.new(CorrectInTimeChallenge, 2, Date.today).call
ChallengeCreatorService.new(CorrectPerAcceptanceRateChallenge, 1, Date.today).call
ChallengeCreatorService.new(ReviewAttemptedChallenge, 2, Date.today).call
ChallengeCreatorService.new(ExperienceGainChallenge, 1, Date.today).call
ChallengeCreatorService.new(StudyTimeChallenge, 2, Date.today).call
p "Created #{Challenge.count} challenges"

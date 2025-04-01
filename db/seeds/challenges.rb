ChallengeCreatorService.new(CorrectSubmissionChallengeFactory, 1, Date.today).call
ChallengeCreatorService.new(CorrectInSubjectChallengeFactory, 2, Date.today).call
ChallengeCreatorService.new(CorrectInSubjectAndTimeChallengeFactory, 1, Date.today).call
ChallengeCreatorService.new(CorrectInTimeChallengeFactory, 2, Date.today).call
ChallengeCreatorService.new(CorrectPerAcceptanceRateChallengeFactory, 1, Date.today).call
ChallengeCreatorService.new(ReviewAttemptedChallengeFactory, 2, Date.today).call
ChallengeCreatorService.new(ExperienceGainChallengeFactory, 1, Date.today).call
ChallengeCreatorService.new(StudyTimeChallengeFactory, 2, Date.today).call
p "Created #{Challenge.count} challenges"

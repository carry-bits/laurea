class CreateDailyChallengesJob < ApplicationJob
  CHALLENGE_FACTORIES = [
    CorrectInSubjectAndTimeChallengeFactory,
    CorrectInSubjectChallengeFactory,
    CorrectInTimeChallengeFactory,
    CorrectPerAcceptanceRateChallengeFactory,
    CorrectSubmissionChallengeFactory,
    ExperienceGainChallengeFactory,
    ReviewAttemptedChallengeFactory,
    StudyTimeChallengeFactory
  ]

  def perform
    User.find_each do |user|
      create_daily_challenges_for(user.id)
    end
  end

  private

  def create_daily_challenges_for(user_id)
    challenge_factories = CHALLENGE_FACTORIES.sample(3)
    challenge_date = Date.tomorrow.to_s

    challenge_factories.each do |challenge_factory|
      ChallengeCreatorService.new(challenge_factory, user_id, challenge_date).call
    end
  end
end

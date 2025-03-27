class CreateDailyChallengesJob < ApplicationJob
  CHALLENGE_TYPES = [
    CorrectInSubjectAndTimeChallenge,
    CorrectInSubjectChallenge,
    CorrectInTimeChallenge,
    CorrectPerAcceptanceRateChallenge,
    CorrectSubmissionChallenge,
    ExperienceGainChallenge,
    ReviewAttemptedChallenge,
    StudyTimeChallenge
  ]

  def perform
    User.find_each do |user|
      create_daily_challenges_for(user.id)
    end
  end

  private

  def create_daily_challenges_for(user_id)
    challenge_types = CHALLENGE_TYPES.sample(3)
    challenge_date = Date.tomorrow.to_s

    challenge_types.each do |challenge|
      ChallengeCreatorService.new(challenge, user_id, challenge_date).call
    end
  end
end

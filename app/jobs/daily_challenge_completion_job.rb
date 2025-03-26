class DailyChallengeCompletionJob < ApplicationJob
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

  def perform(user_id)
    user = User.find_by(id: user_id)

    daily_challenges = user.challenges.daily
    return unless daily_challenges.all?(&:completed?) 

    user.update!(total_experience: user.total_experience + 100)
    p "❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️"
  end
end

class UpdateChallengesProgressesJob < ApplicationJob
  def perform(submission_id)
    submission = Submission.find(submission_id)
    return if submission.nil?

    ChallengeProgressUpdaterService.new(submission).call
  end
end

class UpdateChallengesProgressJob < ApplicationJob
  def perform(submission_id)
    submission = Submission.find_by(id: submission_id)

    ChallengeProgressUpdaterService.new(submission).call
  end
end

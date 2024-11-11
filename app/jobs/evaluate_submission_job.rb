class EvaluateSubmissionJob < ApplicationJob
  def perform(submission_id)
    @submission = Submission.find(submission_id)
    QuestionExperienceGain.create_when_submitted(@submission) if @submission.correct?
  end
end

class CorrectInSubjectChallenge < Challenge
  validates :subject, presence: true

  def self.update_progress(submission_id)
    challenge_progress = ChallengeProgress.find_by(challenge_id: self.id)
    challenge_subject = self.subject
    submission = Submission.find(submission_id)

    if challenge_subject == submission.subject && submission.correct?
      challenge_progress.done += 1
    end
  end
end

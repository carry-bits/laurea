class CorrectInSubjectAndTimeChallenge < Challenge
  validates :subject, :time_limit, presence: true

  def self.update_progress(submission_id)
    challenge_progress = ChallengeProgress.find_by(challenge_id: self.id)
    challenge_subject = self.subject
    submission = Submission.find(submission_id)

    if challenge_subject == submission.subject && submission.correct?
      if challenge_progress.duration <= self.time_limit
        challenge_progress.done += 1
      elsif challenge_progress.duration > self.time_limit
        challenge_progress.duration = submission.duration
        challenge_progress.done = 1
      end
    end
  end
end

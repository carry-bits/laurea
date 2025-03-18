class CorrectInTimeChallenge < Challenge
   validates :time_limit, presence: true

  def self.validation(submission_id)
    challenge_progress = ChallengeProgress.find_by(challenge_id: self.id)
    submission = Submission.find(submission_id)

    if challenge_progress.duration <= self.time_limit
      challenge_progress.value += 1
    elsif challenge_progress.duration > self.time_limit
      challenge_progress.duration = submission.duration
      challenge_progress.value = 1
    end
  end
end

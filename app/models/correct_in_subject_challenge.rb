class CorrectInSubjectChallenge < Challenge
  validates :subject, presence: true

  def update_progress(submission_id)
    return if self.completed?

    challenge_progress = ChallengeProgress.find_or_create_by(challenge_id: self.id) do |cp|
      cp.done = 0
    end

    challenge_subject = self.subject
    submission = Submission.find(submission_id)

    if challenge_subject == submission.subject && submission.correct?
      challenge_progress.done += 1

      challenge_progress.save!
    end
  end

  def description
    I18n.t("challenges.descriptions.correct_in_subject", goal: self.goal, subject: I18n.t("subjects.#{self.subject}"))
  end
end

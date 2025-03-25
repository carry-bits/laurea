class CorrectInSubjectChallenge < Challenge
  validates :subject, presence: true

  def update_progress(submission_id)
    return if self.completed?

    challenge_progress = self.progress
    challenge_subject = self.subject
    submission = Submission.find(submission_id)

    if challenge_subject == submission.subject && submission.correct?
      challenge_progress.update!(done: [ challenge_progress.done + 1, self.goal ].min)
    end
  end

  def description
    I18n.t("challenges.descriptions.correct_in_subject", goal: self.goal, subject: I18n.t("subjects.#{self.subject}"))
  end
end

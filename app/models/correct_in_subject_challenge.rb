class CorrectInSubjectChallenge < Challenge
  validates :subject, presence: true

  def update_progress(submission_id)
    return if self.completed?

    submission = Submission.find(submission_id)


    if submission.subjects.include?(self.subject) && submission.correct?
      self.progress.update!(done: [ self.progress.done + 1, self.goal ].min)
    end
  end

  def description
    I18n.t("challenges.descriptions.correct_in_subject", goal: self.goal, subject: I18n.t("subjects.#{self.subject}"))
  end

  def image
    "challenge_quality_image.svg"
  end
end

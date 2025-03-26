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

  def self.create_for(user_id, date)
    random_subject = Challenge.subjects.keys.sample
    goal = rand(3..8)

    self.create!(user_id: user_id, date: date, subject: random_subject, goal: goal)
  end
end

class QuestionExperienceGain < ExperienceGain
  def self.create_when_submitted(submission)
    experience_value = calculate_experience(submission)
    user = submission.user
    first_time = user.submissions.where(question_id: submission.question_id).count == 1
    duration = (submission.created_at - submission.started_at).to_i

    create!(
      user: user,
      submission: submission,
      value: experience_value,
      first_time: first_time,
      duration: duration
    )
  end

  def self.calculate_experience(submission)
    base_experience = 30
    penalty_free_duration = 180
    duration = (submission.created_at - submission.started_at).to_i

    if duration <= penalty_free_duration
      base_experience
    else
      penalty_duration = duration - penalty_free_duration
      penalty_interval = 30
      discounted_experience = 5

      penalty = (penalty_duration / penalty_interval) * discounted_experience

      [ base_experience - penalty, 0 ].max
    end
  end
end

class QuestionExperienceGain < ExperienceGain
  def self.create_when_submitted(submission)
    user = submission.user
    first_time = !user.submissions
                     .where(question_id: submission.question_id)
                     .where.not(id: submission.id)
                     .any?(&:correct?)

    experience_value = calculate_experience(submission, first_time)
    duration = (submission.created_at - submission.started_at).to_i

    create!(
      user: user,
      submission: submission,
      value: experience_value,
      first_time: first_time,
      duration: duration
    )
  end

  def self.calculate_experience(submission, first_time)
    if first_time
      base_experience = 25
      bonus_duration = 180
      bonus_points = 5
      penalty_free_duration = 300
      submission_duration = (submission.created_at - submission.started_at).to_i

      if submission_duration <= bonus_duration
        base_experience + bonus_points
      elsif submission_duration > bonus_duration && submission_duration <= penalty_free_duration
        base_experience
      else
        penalty_duration = submission_duration - penalty_free_duration
        penalty_interval = 30
        discounted_experience = 1

        penalty = (penalty_duration / penalty_interval) * discounted_experience

        [ base_experience - penalty, 15 ].max
      end
    else
      repeat_attempt_experience = 5

      repeat_attempt_experience
    end
  end
end

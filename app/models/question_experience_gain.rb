class QuestionExperienceGain < ExperienceGain
  BASE_EXPERIENCE = 25
  BONUS_POINTS = 5
  BONUS_DURATION = 180
  PENALTY_FREE_DURATION = 300

  def self.create_when_submitted(submission)
    user = submission.user
    first_time = !user.submissions
                     .where(question_id: submission.question_id)
                     .where.not(id: submission.id)
                     .any?(&:correct?)

    experience_value = calculate_experience(submission, first_time)
    duration = submission.duration

    create!(
      user: user,
      submission: submission,
      value: experience_value,
      first_time: first_time,
    )
  end

  def self.calculate_experience(submission, first_time)
    if first_time
      submission_duration = submission.duration

      if submission_duration <= BONUS_DURATION
        BASE_EXPERIENCE + BONUS_POINTS
      elsif submission_duration > BONUS_DURATION && submission_duration <= PENALTY_FREE_DURATION
        BASE_EXPERIENCE
      else
        penalty_duration = submission_duration - PENALTY_FREE_DURATION
        penalty_interval = 30
        discounted_experience = 1

        penalty = (penalty_duration / penalty_interval) * discounted_experience

        [ BASE_EXPERIENCE - penalty, 15 ].max
      end
    else
      repeat_attempt_experience = 5

      repeat_attempt_experience
    end
  end
end

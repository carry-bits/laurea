class QuestionExperienceGain < ExperienceGain
  BASE_EXPERIENCE = 25
  BONUS_POINTS = 5
  BONUS_DURATION = 180
  PENALTY_FREE_DURATION = 300
  PENALTY_INTERVAL = 30
  DISCOUNTED_EXPERIENCE = 1
  REPEAT_ATTEMPT_EXPERIENCE = 5

  def self.create_when_submitted(submission)
    user = submission.user
    first_time = !user.submissions
                     .where(question_id: submission.question_id)
                     .where.not(id: submission.id)
                     .any?(&:correct?)

    experience_value = calculate_experience(submission, first_time)

    create!(
      user: user,
      submission: submission,
      value: experience_value,
      first_time: first_time,
    )
  end

  def self.calculate_experience(submission, first_time)
    if first_time
      if submission.duration <= BONUS_DURATION
        BASE_EXPERIENCE + BONUS_POINTS
      elsif submission.duration > BONUS_DURATION && submission.duration <= PENALTY_FREE_DURATION
        BASE_EXPERIENCE
      else
        penalty_duration = submission.duration - PENALTY_FREE_DURATION
        penalty = (penalty_duration / PENALTY_INTERVAL) * DISCOUNTED_EXPERIENCE

        [ BASE_EXPERIENCE - penalty, 15 ].max
      end
    else
      REPEAT_ATTEMPT_EXPERIENCE
    end
  end
end

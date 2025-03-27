class ChallengeCreatorService
  def initialize(challenge_class, user_id, date)
    @challenge_class = challenge_class
    @user_id = user_id
    @date = date
  end

  def call
    ActiveRecord::Base.transaction do
      challenge = send("create_#{challenge_type}")
      ChallengeProgress.create!(challenge: challenge, initial_xp: challenge.user.total_experience)
    end
  rescue NoMethodError
    raise NotImplementedError, "Challenge type #{@challenge_class.name} is not supported"
  end

  private

  def challenge_type
    @challenge_class.name.underscore
  end

  def create_correct_in_subject_and_time_challenge
    goal = random_goal(3..8)
    @challenge_class.create!(
      user_id: @user_id,
      date: @date,
      subject: random_subject,
      goal: goal,
      time_limit: goal * 180
    )
  end

  def create_correct_in_subject_challenge
    @challenge_class.create!(
      user_id: @user_id,
      date: @date,
      subject: random_subject,
      goal: random_goal(3..8)
    )
  end

  def create_correct_in_time_challenge
    goal = random_goal(3..8)
    @challenge_class.create!(
      user_id: @user_id,
      date: @date,
      goal: goal,
      time_limit: goal * 180
    )
  end

  
  def create_correct_per_acceptance_rate_challenge
    @challenge_class.create!(
      user_id: @user_id,
      date: @date,
      goal: random_goal(3..8),
      min_acceptance_rate: 0,
      max_acceptance_rate: rand(30..80)
    )
  end

  def create_correct_submission_challenge
    @challenge_class.create!(
      user_id: @user_id,
      date: @date,
      goal: random_goal(3..8),
    )
  end

  def create_experience_gain_challenge
    @challenge_class.create!(
      user_id: @user_id,
      date: @date,
      goal: random_goal(90..240),
    )
  end

  def create_review_attempted_challenge
    @challenge_class.create!(
      user_id: @user_id,
      date: @date,
      goal: random_goal(3..8),
    )
  end

  def create_study_time_challenge
    @challenge_class.create!(
      user_id: @user_id,
      date: @date,
      goal: random_goal(5..25),
    )
  end

  def random_subject
    Challenge.subjects.keys.sample
  end

  def random_goal(range)
    rand(range)
  end
end

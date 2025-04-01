class ChallengeCreatorService
  def initialize(challenge_factory, user_id, date)
    @challenge_factory = challenge_factory
    @user_id = user_id
    @date = date
  end

  def call
    ActiveRecord::Base.transaction do
      challenge = @challenge_factory.create_challenge(@user_id, @date)
      ChallengeProgress.create!(challenge: challenge, initial_xp: challenge.user.total_experience)
    end
  rescue NoMethodError
    raise NotImplementedError, "Challenge factory #{@challenge_factory.name} does not exist"
  end
end

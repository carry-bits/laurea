class ChallengesController < ApplicationController
  def create
    ActiveRecord::Base.transaction do
      challenge = Challenge.create!(challenge_params)
      ChallengeProgress.create!(challenge: challenge, initial_xp: challenge.user.total_experience)
      challenge
    end
  end

  private

  def challenge_params
    params.require(:challenge).permit(:user_id, :goal, :date, :subject, :time_limit, :min_acceptance_rate, :max_acceptance_rate, :type)
  end
end

module Users
  class ChallengesController < ApplicationController
    before_action :set_daily_challenges_duration, only: :index

    def index
      @challenges = Challenge.all
    end
  end
end

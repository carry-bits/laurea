module Users
  class ChallengesController < ApplicationController
    before_action :set_daily_challenges_duration, only: :index

    def index
      @challenges = Challenge.all
    end

    private

    def set_daily_challenges_duration
      time_remaining = (Date.tomorrow.midnight - Time.current).to_i
    
      if time_remaining >= 3600
        count = time_remaining / 3600
        @time_remaining = I18n.t("challenges.time_duration.hours", count: count)
      else
        count = time_remaining / 60
        @time_remaining = I18n.t("challenges.time_duration.minutes", count: count)
      end
    end
  end
end

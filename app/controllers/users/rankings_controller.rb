module Users
  class RankingsController < ApplicationController
    def show
      @ranking = Rank.call
    end
  end
end

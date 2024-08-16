module Users
  class RankingsController < ApplicationController
    def show
      @pagy, @ranking = pagy_array(Rank.call, items: 50)
    end
  end
end

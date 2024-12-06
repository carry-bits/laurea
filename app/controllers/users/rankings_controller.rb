module Users
  class RankingsController < ApplicationController
    def show
      @first_page = !params[:page] || params[:page] == "1"
      @pagy, @ranking = pagy_array(Rank.call, items: 50)
    end
  end
end

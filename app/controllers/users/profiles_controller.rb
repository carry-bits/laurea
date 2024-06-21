module Users
  class ProfilesController < ApplicationController

    def profile
      @user = current_user
    end

    def rank
      @rank = Rank.call(current_user.id)[0]['rank']
    end

  end
end

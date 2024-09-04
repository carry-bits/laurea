module Users
  class ProfilesController < ApplicationController
    def profile
      @user = current_user
      favorited_questions = @user.favorited_questions.select_status(@user.id)
      @pagy, @favorited_questions = pagy(favorited_questions)
    end

    def rank
      @rank = Rank.call(current_user.id)[0]['rank']
    end
  end
end

module Users
  class UsersController < ApplicationController
    def show
      @user = User.find(params[:id])
      @user_rank = Rank.call(@user.id).first&.[]("rank")
    end
  end
end

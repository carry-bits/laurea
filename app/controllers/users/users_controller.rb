module Users
  class UsersController < ApplicationController
    def show
      @user = User.find(params[:id])
      @rank = Rank.call(@user.id)[0]["rank"]
    end
  end
end

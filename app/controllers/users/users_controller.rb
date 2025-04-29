module Users
  class UsersController < ApplicationController
    before_action :set_user
    def show
      @rank = Rank.call(@user.id)[0]["rank"]
    end

    private

    def set_user
      @user = User.find(params[:id])
    end
  end
end

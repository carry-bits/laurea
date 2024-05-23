module Users
  class ProfileController < ApplicationController

    def show
      @user = current_user
    end

  end
end

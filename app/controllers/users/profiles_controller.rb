module Users
  class ProfilesController < ApplicationController

    def profile
      @user = current_user
    end

  end
end

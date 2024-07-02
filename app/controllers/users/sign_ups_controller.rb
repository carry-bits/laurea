module Users
  class SignUpsController < ApplicationController
    skip_before_action :authenticate_user!
    skip_before_action :authorize_user

    layout 'application'

    def success
      render 'pages/sign_up/success'
    end
  end
end

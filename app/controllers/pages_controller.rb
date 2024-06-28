class PagesController < ApplicationController
  def home
    render 'home'
  end

  def privacy_policy
  end

  def terms_of_use
  end

  def sign_up_success
    render 'pages/sign_up/success'
  end
end

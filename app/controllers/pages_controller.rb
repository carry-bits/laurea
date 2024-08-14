class PagesController < ApplicationController
  before_action :redirect_if_authenticated, only: :home

  def home
    render "home"
  end

  def privacy_policy
  end

  def terms_of_use
  end

  private

  def redirect_if_authenticated
    redirect_to users_questions_path if user_signed_in?
  end
end

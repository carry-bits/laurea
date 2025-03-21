class AchievementsController < ApplicationController
  def index
    @achievements = Achievement.all
  end

  def show
  end

  def edit
  end
end

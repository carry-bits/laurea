module Admin
  class AchievementsController < ApplicationController
    before_action :set_achievement, only: [ :show,  :edit, :update ]
    before_action :set_achievement_types, only: [ :new, :create, :edit, :update ]
    def index
      @achievements = Achievement.all
    end

    def show
      @achievement = Achievement.find(params[:id])
    end

    def new
      @achievement = Achievement.new
    end

    def create
      @achievement = Achievement.new(achievement_params)
      if @achievement.save
        redirect_to admin_achievement_path(@achievement)
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      @achievement = Achievement.find(params[:id])
    end

    def update
      @achievement = Achievement.find(params[:id])
      if @achievement.update(achievement_params)
        redirect_to admin_achievement_path(@achievement)
      else
        render :edit, status: :unprocessable_entity
      end
    end

    private

    def set_achievement_types
      @achievement_types = Achievement.distinct.pluck(:type).map do |type|
        [ t("activerecord.models.achievement/type.#{type.underscore}"), type ]
      end
    end

    def set_achievement
      @achievement = Achievement.find(params[:id])
    end

    def achievement_params
      params.require(:achievement).permit(:name, :badge_image, :type, :description, :level, :score)
    end
  end
end

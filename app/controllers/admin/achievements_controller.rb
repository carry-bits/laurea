module Admin
  class AchievementsController < ApplicationController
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
        redirect_to @achievement
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
<<<<<<< HEAD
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

    def achievement_params
      params.require(:achievement).permit(:name, :badge_image, :type, :description, :level, :score)
    end
=======
      @achievement = Achievement.find_by(params[:id])
    end

    private
      def achievement_params
        params.require(:achievement).permit(:name, :badge_image)
      end
>>>>>>> 45dec1f (feat: implement achievements index)
  end
end

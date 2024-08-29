module Users
  class FavoritesController < ApplicationController
    before_action :set_question
    def create
      @favorite = current_user.favorites.new(favoritable: find_favoritable)

      respond_to do |format|
        if @favorite.save
          format.turbo_stream
        else
          format.html { render :new, status: :unprocessable_entity }
        end
      end
    end

    def destroy
      @favorite = current_user.favorites.find_by(favoritable: find_favoritable)
      @favorite.destroy
    end

    private

    def find_favoritable
      params[:favoritable_type].constantize.find(params[:favoritable_id])
    end
  end
end

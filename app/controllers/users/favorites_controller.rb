class FavoritesController < ApplicationController
  
  def create
    @favorite = Favorite.new(favorite_params)
  end

  def destroy
    @favorite = current_user.favorites.find(params[:id])
    @favorite.destroy
  end

  private

  def favorite_params
    params.require(:favorite).permit(:user_id, :question_id)
  end
end

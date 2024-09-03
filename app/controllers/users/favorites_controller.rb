module Users
  class FavoritesController < ApplicationController
    def create
      @favorite = current_user.favorites.new(favoritable: find_favoritable)
      if @favorite.save
        respond_to do |format|
          format.html { redirect_to request.referer, notice: "Favorito adicionado com sucesso." }
          format.js
        end
      end
    end

    def destroy
      @favorite = current_user.favorites.find_by(favoritable: find_favoritable)
      if @favorite&.destroy
        respond_to do |format|
          format.html { redirect_to request.referer, notice: "Favorito removido com sucesso." }
          format.js
        end
      end
    end

    private

    def find_favoritable
      params[:favoritable_type].constantize.find(params[:favoritable_id])
    end
  end
end

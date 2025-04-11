module Admin
  class ApplicationController < ::ApplicationController
    include Pagy::Backend

    before_action :authenticate_user!
    before_action :require_admin

    private

    def require_admin
      return if user_signed_in? && current_user.admin?

      flash[:alert] = 'Você não tem permissão para acessar essa página.'
      redirect_to root_path
    end
  end
end

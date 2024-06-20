module Users
  class ApplicationController < ActionController::Base
    include Pagy::Backend

    before_action :authenticate_user!
    before_action :authorize_user

    private

    def authorize_user
      return if current_user.created_at + 30.days > DateTime.current

      return if Stripe::Entitlements::ActiveEntitlement.list({ customer: current_user.stripe_customer_id })["data"].present?

      redirect_to users_checkouts_path
    end
  end
end

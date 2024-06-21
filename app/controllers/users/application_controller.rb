module Users
  class ApplicationController < ActionController::Base
    include Pagy::Backend

    before_action :authenticate_user!
    before_action :authorize_user

    private

    def authorize_user
      unless free_trial? || subscribed?
        redirect_to users_checkouts_path
      end
    end

    def free_trial?
      current_user.created_at + 30.days > DateTime.current
    end

    def subscribed?
      Stripe::Entitlements::ActiveEntitlement.list({ customer: current_user.stripe_customer_id })["data"].present?
    end
  end
end

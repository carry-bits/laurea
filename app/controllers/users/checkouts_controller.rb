module Users
  class CheckoutsController < Users::ApplicationController
    def index
      @prices = Stripe::Price.list(lookup_keys: [:monthly, :yearly], active: true, expand: ["data.product"]).data.sort_by(&:unit_amount)
    end

    def create
      session = Stripe::Checkout::Session.create({
        customer: current_user.stripe_customer_id,
        mode: "subscription",
        line_items: [{
          quantity: 1,
          price: params[:price_id]
        }],
        success_url: users_questions_url,
        cancel_url: users_questions_url,
      })

      redirect_to session.url, status: :see_other, allow_other_host: true
    end

    private

    def authorize_user
      return if current_user.created_at + 30.days > DateTime.current

      return if Stripe::Entitlements::ActiveEntitlement.list({ customer: current_user.stripe_customer_id })["data"].blank?

      redirect_to users_questions_path
    end
  end
end

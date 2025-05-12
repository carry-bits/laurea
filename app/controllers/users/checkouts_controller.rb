module Users
  class CheckoutsController < ApplicationController
    def index
      @prices = Stripe::Price.list(lookup_keys: [ :monthly, :yearly ], active: true, expand: [ "data.product" ]).data.sort_by(&:unit_amount)
    end

    def create
      session = Stripe::Checkout::Session.create(
        {
          customer: current_user.stripe_customer_id,
          mode: "subscription",
          line_items: [{
            quantity: 1,
            price: params[:price_id]
          }],
          success_url: questions_url,
          cancel_url: questions_url
        }.tap do |data|
          if current_user.coupon&.stripe_coupon_id.present?
            data[:discounts] = [{ coupon: current_user.coupon.stripe_coupon_id }]
          end
        end
      )
    
      redirect_to session.url, status: :see_other, allow_other_host: true
    end    

    private

    def authorize_user
      if free_trial? || subscribed?
        redirect_to questions_path
      end
    end
  end
end

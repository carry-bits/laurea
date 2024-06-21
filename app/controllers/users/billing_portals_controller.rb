module Users
  class BillingPortalsController < ApplicationController
    def index
      session = Stripe::BillingPortal::Session.create({
        customer: current_user.stripe_customer_id,
        return_url: users_profile_url
      })

      redirect_to session.url, status: :see_other, allow_other_host: true
    end
  end
end

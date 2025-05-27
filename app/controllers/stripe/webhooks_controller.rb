module Stripe
  class WebhooksController < ApplicationController
    skip_before_action :verify_authenticity_token

    def create
      webhook_secret = 'whsec_6ed8f919ce6d4614a7653c3c3251cea7028d73797356d1bd7cb50a41245e438a'
      payload = request.body.read

      sig_header = request.env["HTTP_STRIPE_SIGNATURE"]

      event = Stripe::Webhook.construct_event(
        payload, sig_header, webhook_secret
      )

      event_type = event["type"]
      data = event["data"]
      data_object = data["object"]

      if event.type == "customer.created"
        customer = event.data.object
        user = User.find_by(email: customer.email)
        user.update(stripe_customer_id: customer.id)
      end

      render json: { message: "OK" }, status: :ok
    end
  end
end

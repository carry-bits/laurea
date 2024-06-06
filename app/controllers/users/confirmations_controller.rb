# frozen_string_literal: true

class Users::ConfirmationsController < Devise::ConfirmationsController
  # GET /resource/confirmation/new
  def new
    user = User.find_by(confirmation_token: params[:confirmation_token])
    if user
      user.confirm
      sign_in(user)
      redirect_to root_path, notice: t("devise.confirmations.confirmed")
    else
      redirect_to new_user_session_path, alert: t("devise.failure.unconfirmed")
    end
  end

  # POST /resource/confirmation
  def create
    super
  end

  # GET /resource/confirmation?confirmation_token=abcdef
  def show
    super
  end

  protected

  # The path used after resending confirmation instructions.
  def after_resending_confirmation_instructions_path_for(resource_name)
    super(resource_name)
  end

  # The path used after confirmation.
  def after_confirmation_path_for(resource_name, resource)
    super(resource_name, resource)
  end
end

# Load the Rails application.
require_relative "application"

# Initialize the Rails application.
Rails.application.initialize!

ActionMailer::Base.smtp_settings = {
  address: "email-smtp.us-east-1.amazonaws.com",
  authentication: :plain,
  port: 587,
  user_name: Rails.application.credentials.dig(:aws_ses, :access_key_id),
  password: Rails.application.credentials.dig(:aws_ses, :secret_access_key)
}

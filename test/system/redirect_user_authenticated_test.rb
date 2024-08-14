# require "application_system_test_case"
# require "minitest/autorun"
# require "minitest/mock"
# require "devise/test/integration_helpers"

# class RedirectUserAuthenticatedTest < ApplicationSystemTestCase
#   include Devise::Test::IntegrationHelpers

#   def setup
#     @stripe_customer_mock = Minitest::Mock.new
#     @stripe_customer_mock.expect :id, "cus_123456789"

#     Stripe::Customer.stub(:create, @stripe_customer_mock) do
#       @user = User.create!(full_name: "Priscila Sabino", email: "priscila@example.com",
#                           password: "ValidPassword1!", password_confirmation: "ValidPassword1!",
#                           confirmed_at: Time.now)
#     end
#   end
#   test "authenticated user visit root path" do
#     login_as @user
#     visit root_path

#     assert_current_path users_questions_path
#   end

#   test "authenticated user visit sign in page" do
#     login_as @user
#     visit user_session_path

#     assert_current_path users_questions_path
#   end

#   test "authenticated user visit sign up page" do
#     login_as @user
#     visit new_user_registration_path

#     assert_current_path users_questions_path
#   end
# end

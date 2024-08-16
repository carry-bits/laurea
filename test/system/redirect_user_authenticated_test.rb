require "application_system_test_case"
require "minitest/autorun"
require "minitest/mock"
require "devise/test/integration_helpers"

class RedirectUserAuthenticatedTest < ApplicationSystemTestCase
  def setup
    @stripe_customer_mock = Minitest::Mock.new
    @stripe_customer_mock.expect :id, "cus_123456789"

    Stripe::Customer.stub(:create, @stripe_customer_mock) do
      @user = User.create!(full_name: "Priscila Sabino", email: "priscila@example.com",
                          password: "ValidPassword1!", password_confirmation: "ValidPassword1!",
                          confirmed_at: Time.now)
    end
  end

  test "authenticated user visit root path" do
    skip "waiting github CI configuration"
    login_as @user
    visit root_path

    assert_current_path user_root_path
    assert page.has_content? "Instituição"
    assert page.has_content? "Ano"
    assert page.has_content? "Status"
  end

  test "authenticated user visit sign in page" do
    skip "waiting github CI configuration"
    login_as @user
    visit user_session_path

    assert_current_path users_questions_path
    assert page.has_content? "Instituição"
    assert page.has_content? "Ano"
    assert page.has_content? "Status"
  end

  test "authenticated user visit sign up page" do
    skip "waiting github CI configuration"
    login_as @user
    visit new_user_registration_path

    assert_current_path user_root_path
    assert page.has_content? "Instituição"
    assert page.has_content? "Ano"
    assert page.has_content? "Status"
  end
end

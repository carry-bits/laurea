require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "password does not meet criteria" do
    user = User.new(full_name: "Priscila Sabino", username: "priscila.sabino", email: "priscila@email.com", password: "123", password_confirmation: "123")

    assert_not user.valid?
    assert user.errors[:password].any?
    assert_includes user.errors[:password], "não atende aos requisitos de segurança"
  end

  test "password must be at least 8 characters" do
    user = User.new(full_name: "Priscila Sabino", username: "priscila.sabino", email: "priscila@email.com", password: "1234567", password_confirmation: "1234567")

    assert_not user.valid?
    assert_includes user.errors[:password], "não atende aos requisitos de segurança"
  end

  test "password must include at least one digit" do
    user = User.new(full_name: "Priscila Sabino", username: "priscila.sabino", email: "priscila@email.com", password: "Password!", password_confirmation: "Password!")

    assert_not user.valid?
    assert_includes user.errors[:password], "não atende aos requisitos de segurança"
  end

  test "password must include at least one lowercase letter" do
    user = User.new(full_name: "Priscila Sabino", username: "priscila.sabino", email: "priscila@email.com", password: "PASSWORD123!", password_confirmation: "PASSWORD123!")

    assert_not user.valid?
    assert_includes user.errors[:password], "não atende aos requisitos de segurança"
  end

  test "password must include at least one uppercase letter" do
    user = User.new(full_name: "Priscila Sabino", username: "priscila.sabino", email: "priscila@email.com", password: "password123!", password_confirmation: "password123!")

    assert_not user.valid?
    assert_includes user.errors[:password], "não atende aos requisitos de segurança"
  end

  test "password must include at least one special character" do
    user = User.new(full_name: "Priscila Sabino", username: "priscila.sabino", email: "priscila@email.com", password: "Password123", password_confirmation: "Password123")

    assert_not user.valid?
    assert_includes user.errors[:password], "não atende aos requisitos de segurança"
  end

  test "password must meet all criteria to be valid" do
    user = User.new(full_name: "Priscila Sabino", username: "priscila.sabino", email: "priscila@email.com", password: "Password123!", password_confirmation: "Password123!")

    assert user.valid?
  end
end

require "application_system_test_case"
require "minitest/autorun"
require "minitest/mock"

class UserRegistrationTest < ApplicationSystemTestCase
  test "user can register with a valid password" do
    @stripe_customer_mock = Minitest::Mock.new
    @stripe_customer_mock.expect :id, "abc_123456789"

    Stripe::Customer.stub(:create, @stripe_customer_mock) do
      visit root_path
      click_on "LOGIN"
      click_on "Criar nova conta"

      fill_in "Nome completo", with: "Priscila Sabino"
      fill_in "Username", with: "priscila.sabino"
      fill_in "E-mail", with: "teste@email.com"
      fill_in "Digite sua senha", with: "ValidPassword1!"
      fill_in "Digite novamente sua senha", with: "ValidPassword1!"

      click_on "Cadastrar"

      assert_text "Obrigado por se cadastrar na Laurea.io!"
      assert_current_path sign_up_success_path
    end
  end

  test "password criteria update in real time" do
    @stripe_customer_mock = Minitest::Mock.new
    @stripe_customer_mock.expect :id, "abc_123456789"

    Stripe::Customer.stub(:create, @stripe_customer_mock) do
      visit new_user_registration_path

      fill_in "Digite sua senha", with: "123"

      assert_selector '[data-password-validation-target="minLengthError"]', visible: true
      assert_selector '[data-password-validation-target="lowercaseError"]', visible: true
      assert_selector '[data-password-validation-target="uppercaseError"]', visible: true
      assert_selector '[data-password-validation-target="numberError"]', visible: false
      assert_selector '[data-password-validation-target="symbolError"]', visible: true

      fill_in "Digite sua senha", with: "Password123!"

      assert_selector '[data-password-validation-target="minLengthCheck"]', visible: true
      assert_selector '[data-password-validation-target="lowercaseCheck"]', visible: true
      assert_selector '[data-password-validation-target="uppercaseCheck"]', visible: true
      assert_selector '[data-password-validation-target="numberCheck"]', visible: true
      assert_selector '[data-password-validation-target="symbolCheck"]', visible: true
    end
  end

  test "user cannot register if password confirmation does not match" do
    visit new_user_registration_path

    fill_in "Nome completo", with: "Priscila Sabino"
    fill_in "Username", with: "priscila.sabino"
    fill_in "E-mail", with: "teste@email.com"
    fill_in "Digite sua senha", with: "ValidPassword1!"
    fill_in "Digite novamente sua senha", with: "DifferentPassword1!"

    click_on "Cadastrar"

    assert_text "As senhas não estão iguais"
    assert_current_path new_user_registration_path
  end
end

class UserInitalDaillyChallengesTest < ApplicationSystemTestCase
  test "create 3 daily challenges after user creation" do
    user = User.create!(email: "pri@gmail.com", full_name: "priscila.sabino", username: "priscila.teste", password: "ValidPassword123.")
    user.confirm
    assert_not_nil user

    daily_challenges = Challenge.where(user_id: user.id, date: Date.today)
    assert_equal 3, daily_challenges.count
  end
end

class UserRoutesTest < ApplicationSystemTestCase
  def setup
    @stripe_customer_mock = Minitest::Mock.new
    @stripe_customer_mock.expect :id, "abc_123456789"

    Stripe::Customer.stub(:create, @stripe_customer_mock) do
      @user = create(:user)
    end
    @question = create(:question)
  end

  test "authenticated user visit root path" do
    login_as @user
    visit root_path

    assert_current_path root_path
    assert page.has_content? "Provas"
    assert page.has_content? "Ano"
    assert page.has_content? "Disciplina"
  end

  test "authenticated user visit sign in page" do
    login_as @user
    visit user_session_path

    assert_current_path questions_path
    assert page.has_content? "Provas"
    assert page.has_content? "Ano"
    assert page.has_content? "Disciplina"
  end

  test "authenticated user visit sign up page" do
    login_as @user
    visit new_user_registration_path

    assert_current_path root_path
    assert page.has_content? "Provas"
    assert page.has_content? "Ano de prova"
    assert page.has_content? "Disciplina"
  end
end

class UserFavoriteQuestionTest < ApplicationSystemTestCase
  def setup
    @stripe_customer_mock = Minitest::Mock.new
    @stripe_customer_mock.expect :id, "abc_123456789"

    Stripe::Customer.stub(:create, @stripe_customer_mock) do
      @user = create(:user)
    end
    @question = create(:question)
    @question_two = create(:question)
  end

  test "user favorite question" do
    login_as @user

    visit question_path(@question)

    assert_no_selector ".favorite-button"
    find(".unfavorite-button").click

    assert_selector ".favorite-button"
  end

  test "user unfavorite question" do
    @user.favorites.create!(favoritable: @question)

    login_as @user

    visit question_path(@question)

    assert_no_selector ".unfavorite-button"
    find(".favorite-button").click

    assert_selector ".unfavorite-button"
  end
end

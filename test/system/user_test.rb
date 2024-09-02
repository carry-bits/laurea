require "application_system_test_case"
require "minitest/autorun"
require "minitest/mock"

class UserRegistrationTest < ApplicationSystemTestCase
  test "user can register with a valid password" do
    stripe_customer_mock = Minitest::Mock.new

    Stripe::Customer.stub(:create, stripe_customer_mock) do
      visit root_path
      click_on "LOGIN"
      click_on "Criar nova conta"

      fill_in "Nome completo", with: "Priscila Sabino"
      fill_in "E-mail", with: "teste@email.com"
      fill_in "Digite sua senha", with: "ValidPassword1!"
      fill_in "Digite novamente sua senha", with: "ValidPassword1!"

      click_on "Cadastrar"

      assert_text "Obrigado por se cadastrar na Laurea.io!"
      assert_current_path sign_up_success_path
    end
  end

  test "user cannot register with a weak password" do
    visit new_user_registration_path

    fill_in "Nome completo", with: "Priscila Sabino"
    fill_in "E-mail", with: "teste@email.com"
    fill_in "Digite sua senha", with: "weak"
    fill_in "Digite novamente sua senha", with: "weak"

    click_on "Cadastrar"

    assert_text "Senha muito curta"
    assert_text "Senha deve incluir pelo menos um dígito (número)"
    assert_text "Senha deve incluir pelo menos uma letra maiúscula"
    assert_text "Senha deve incluir pelo menos um caractere especial"
    assert_text "Senha deve ter no mínimo 8 caracteres"
    assert_current_path new_user_registration_path
  end

  test "user cannot register with a password without a digit" do
    visit new_user_registration_path

    fill_in "Nome completo", with: "Priscila Sabino"
    fill_in "E-mail", with: "teste@email.com"
    fill_in "Digite sua senha", with: "NoDigits!"
    fill_in "Digite novamente sua senha", with: "NoDigits!"

    click_on "Cadastrar"

    assert_text "Senha deve incluir pelo menos um dígito (número)"
    assert_current_path new_user_registration_path
  end

  test "user cannot register with a password without a lowercase letter" do
    visit new_user_registration_path

    fill_in "Nome completo", with: "Priscila Sabino"
    fill_in "E-mail", with: "teste@email.com"
    fill_in "Digite sua senha", with: "ALLUPPER1!"
    fill_in "Digite novamente sua senha", with: "ALLUPPER1!"

    click_on "Cadastrar"

    assert_text "Senha deve incluir pelo menos uma letra minúscula"
    assert_current_path new_user_registration_path
  end

  test "user cannot register with a password without a special character" do
    visit new_user_registration_path

    fill_in "Nome completo", with: "Priscila Sabino"
    fill_in "E-mail", with: "teste@email.com"
    fill_in "Digite sua senha", with: "NoSpecial1"
    fill_in "Digite novamente sua senha", with: "NoSpecial1"

    click_on "Cadastrar"

    assert_text "Senha deve incluir pelo menos um caractere especial"
    assert_current_path new_user_registration_path
  end

  test "user cannot register if password confirmation does not match" do
    visit new_user_registration_path

    fill_in "Nome completo", with: "Priscila Sabino"
    fill_in "E-mail", with: "teste@email.com"
    fill_in "Digite sua senha", with: "ValidPassword1!"
    fill_in "Digite novamente sua senha", with: "DifferentPassword1!"

    click_on "Cadastrar"

    assert_text "Confirmação de senha não corresponde"
    assert_current_path new_user_registration_path
  end
end

class UserRoutesTest < ApplicationSystemTestCase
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
    login_as @user
    visit root_path

    assert_current_path root_path
    assert page.has_content? "Instituição"
    assert page.has_content? "Ano"
    assert page.has_content? "Status"
  end

  test "authenticated user visit sign in page" do
    login_as @user
    visit user_session_path

    assert_current_path questions_path
    assert page.has_content? "Instituição"
    assert page.has_content? "Ano"
    assert page.has_content? "Status"
  end

  test "authenticated user visit sign up page" do
    login_as @user
    visit new_user_registration_path

    assert_current_path root_path
    assert page.has_content? "Instituição"
    assert page.has_content? "Ano"
    assert page.has_content? "Status"
  end
end

class UserFavoriteQuestionTest < ApplicationSystemTestCase
  include Capybara::DSL

  def setup
    @stripe_customer_mock = Minitest::Mock.new
    @stripe_customer_mock.expect :id, "cus_123456789"

    Stripe::Customer.stub(:create, @stripe_customer_mock) do
      @user = User.create!(full_name: "Priscila Sabino", email: "priscila@example.com",
                           password: "ValidPassword1!", password_confirmation: "ValidPassword1!",
                           confirmed_at: Time.now)
    end
  end

  test "user favorite question" do
    @question = Question.create!(title: "Português - UFRJ",
                                 content: "Assinale a alternativa corretamente pontuada.")
    @question.tags.create!(key: "year", value: "2024")
    @question.tags.create!(key: "subject", value: "math")
    @question.tags.create!(key: "exam", value: "ufpr")

    login_as @user

    visit question_path(@question)

    assert_no_selector ".favorite-button"
    find(".unfavorite-button").click

    assert_selector ".favorite-button"
  end

  test "user unfavorite question" do
    @question = Question.create!(title: "Português - UFRJ",
                                content: "Assinale a alternativa corretamente pontuada.")
    @question.tags.create!(key: "year", value: "2024")
    @question.tags.create!(key: "subject", value: "math")
    @question.tags.create!(key: "exam", value: "ufpr")

    @user.favorites.create!(favoritable: @question)

    login_as @user

    visit question_path(@question)

    assert_no_selector ".unfavorite-button"
    find(".favorite-button").click

    assert_selector ".unfavorite-button"
  end

  test "user sees favorite questions list on profile page" do
    @question = Question.create!(title: "Português - UFRJ",
                                content: "Assinale a alternativa corretamente pontuada.")
    @question.tags.create!(key: "year", value: "2024")
    @question.tags.create!(key: "subject", value: "math")
    @question.tags.create!(key: "exam", value: "ufpr")

    @question_two = Question.create!(title: "Biologia - ENEM",
                                    content: "Assinale a alternativa corretamente pontuada.")

    @user.favorites.create!(favoritable: @question)
    @user.favorites.create!(favoritable: @question_two)

    login_as @user

    visit profile_path(@user)

    assert_text @question.title
    assert_text @question_two.title
  end
end

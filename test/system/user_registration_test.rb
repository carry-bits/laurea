require "application_system_test_case"
require "minitest/autorun"
require "minitest/mock"

class UserRegistrationTest < ApplicationSystemTestCase
  test "user can register with a valid password" do
    skip "waiting github CI configuration"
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
      assert_current_path users_sign_up_success_path
    end
  end

  test "user cannot register with a weak password" do
    skip "waiting github CI configuration"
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
    skip "waiting github CI configuration"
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
    skip "waiting github CI configuration"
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
    skip "waiting github CI configuration"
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
    skip "waiting github CI configuration"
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

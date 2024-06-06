class UserMailer < ApplicationMailer
  helper ApplicationHelper

  def confirmation_instructions(user, token)
    @user = user
    @token = token
    mail(to: @user.email,
      template_path: "users/mailer",
      subject: "Bem vindo a Laurea")
  end
end

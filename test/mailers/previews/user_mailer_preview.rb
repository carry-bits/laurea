# Preview all emails at http://localhost:3000/rails/mailers/user_mailer
class UserMailerPreview < ActionMailer::Preview
  def confirmation_instructions
    @user = User.first
    @token = @user.confirmation_token
    UserMailer.with(user: @user, token: @token).confirmation_instructions(@user, @token)
  end
end

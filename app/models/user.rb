class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :recoverable, :rememberable, :validatable,
         :trackable, :timeoutable, :confirmable, :lockable

  validates :full_name, presence: true

  has_many :submissions, dependent: :destroy

  def admin?
    email.include?('@carrybits.com')
  end

  def send_confirmation_instructions
    @raw_confirmation_token = confirmation_token
    generate_confirmation_token! unless @raw_confirmation_token

    opts = mail_to = pending_reconfirmation? ? unconfirmed_email : email
    UserMailer.confirmation_instructions(self, @raw_confirmation_token).deliver_now
  end
end

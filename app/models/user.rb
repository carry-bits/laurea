class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :recoverable, :rememberable, :validatable,
         :trackable, :timeoutable, :confirmable, :lockable, :omniauthable, omniauth_providers: [:google_oauth2]

  validates :full_name, presence: true

  has_many :submissions, dependent: :destroy

  def admin?
    email.include?('@carrybits.com')
  end

  def has_omniauth_provider?
    uid.present? && provider.present?
  end

  def self.from_omniauth(auth)
    user = find_by(email: auth.info.email)

    if user
      unless user.has_omniauth_provider?
        user.update!(
          provider: auth.provider,
          uid: auth.uid,
          full_name: auth.info.name
        )
      end
    else
      user = create do |new_user|
        new_user.provider = auth.provider
        new_user.uid = auth.uid
        new_user.email = auth.info.email
        new_user.password = Devise.friendly_token[0, 20]
        new_user.full_name = auth.info.name # assuming the user model has a name
        new_user.avatar_url = auth.info.image # assuming the user model has an image
        # If you are using confirmable and the provider(s) you use validate emails,
        # uncomment the line below to skip the confirmation emails.
        new_user.skip_confirmation!
      end
    end
    user
  end
end

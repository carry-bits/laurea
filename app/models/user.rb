require "net/http"

class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :recoverable, :rememberable, :validatable,
         :trackable, :confirmable, :lockable, :omniauthable, omniauth_providers: [ :google_oauth2 ]

  validate :strong_password
  validates :full_name, presence: true
  validate :is_name_appropriate

  has_many :submissions, dependent: :destroy
  has_many :favorites, dependent: :destroy
  has_many :favorited_questions, through: :favorites, source: :favoritable, source_type: "Question"

  after_create :create_stripe_customer
  after_create :notify_creation

  def admin?
    email.include?("@carrybits.com")
  end

  def has_omniauth_provider?
    uid.present? && provider.present?
  end

  def send_devise_notification(notification, *args)
    devise_mailer.send(notification, self, *args).deliver_later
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

  def streak
    ActiveRecord::Base.connection.execute(
      <<~SQL
        WITH groups AS (
          SELECT
            DENSE_RANK() OVER (ORDER BY DATE(created_at)) AS row_number,
            created_at,
            user_id,
            DATE (DATE(created_at), '-' || (DENSE_RANK() OVER (ORDER BY DATE(created_at))) || ' day') AS date_group
          FROM submissions
          WHERE user_id = #{id}
        )
        SELECT
          COUNT(DISTINCT(row_number)) AS streak,
          MAX (DATE(created_at)) AS max_date
        FROM groups
        GROUP BY date_group
        HAVING max_date >= DATE('NOW', '-1 day')
        ORDER BY max_date DESC
        LIMIT 1;
      SQL
    ).first.try(:[], "streak") || 0
  end

  private

  def create_stripe_customer
    Stripe::Customer.create(email: email)
  end

  def notify_creation
    if Rails.env.production?
      Net::HTTP.post URI("https://hooks.slack.com/services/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"),
                    { username: "laurea.io", icon_emoji: ":ghost:", text: "Contagem de usuários atualizada para *#{User.count}*! Boas-vindas *#{full_name.split.first} #{full_name.split.last[0].upcase}.*" }.to_json,
                    "Content-Type" => "application/json"
    end
  end

  def strong_password
    return if password.blank?

    rules = {
      /\d/ => I18n.t("devise.passwords.new.no_digit"),
      /[a-z]/ => I18n.t("devise.passwords.new.no_lowercase"),
      /[A-Z]/ => I18n.t("devise.passwords.new.no_uppercase"),
      /[[:^alnum:]]/ => I18n.t("devise.passwords.new.no_special_character"),
      /.{8,}/ => I18n.t("devise.passwords.new.too_short")
    }

    rules.each do |regex, message|
      errors.add(:password, message) unless password.match?(regex)
    end
  end

  def is_name_appropriate
    obscene_words = load_obscene_words
    obscene_words.each do |word|
      if full_name.downcase.include?(word)
        errors.add(:full_name, "contains inappropriate language")
        break
      end
    end
  end

  def load_obscene_words
    # Carregar os arquivos YAML
    english_words = YAML.load_file(Rails.root.join("config", "obscene_words", "english_blacklist.yml"))["obscene_words"]
    portuguese_words = YAML.load_file(Rails.root.join("config", "obscene_words", "portuguese_blacklist.yml"))["obscene_words"]

    # Combinar os arrays de palavras
    combined_words = (english_words + portuguese_words).uniq

    combined_words
  end
end

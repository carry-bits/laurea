require "net/http"

class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :recoverable, :rememberable, :validatable,
         :trackable, :confirmable, :lockable, :omniauthable, omniauth_providers: [ :google_oauth2 ]

  attr_accessor :coupon_code

  before_validation :assign_coupon_by_code

  validate :strong_password
  validate :safe_username
  validates :full_name, :username, presence: true
  validates :username, uniqueness: true
  validates :username, length: { in: 3..25 }, format: { with: Regex::USERNAME_ALLOWED_CHARACTERS, message: I18n.t("errors.messages.invalid_character") }, unless: Proc.new { |u| u.username.blank? }

  belongs_to :city, optional: true
  belongs_to :coupon, optional: true
  has_one_attached :avatar
  has_many :votes
  has_many :favorites, dependent: :destroy
  has_many :favorited_questions, through: :favorites, source: :favoritable, source_type: "Question"
  has_many :submissions, dependent: :destroy
  has_many :experience_gains
  has_many :user_achievements
  has_many :achievements, through: :user_achievements
  has_many :challenges
  has_many :challenge_progresses, through: :challenges
  has_and_belongs_to_many :favorite_subjects

  after_create :create_stripe_customer
  after_create :notify_creation
  after_create :create_initial_daily_challenges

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

  def generate_username
    names = self.full_name.split
    base_username = (names.length > 1 ? (names[0] + "." + names[-1]) : names[0]).downcase
    username = base_username

      while User.exists?(username: username)
        random_number = rand(001..999).to_s
        username = "#{base_username}#{random_number}"
      end

      self.update(username: username)
  end

  def total_questions_answered
    submissions.select(:question_id).distinct.count
  end

  def total_study_days
    submissions.select("DATE(created_at)").distinct.count
  end

  def total_submissions
    submissions.count
  end

  def correct_submissions_answered
    submissions.select(&:correct?).count
  end

  def total_acceptance_rate
    return 0 if total_submissions == 0
    100 * correct_submissions_answered / total_submissions
  end

  def update_longest_streak
    return if submissions.order(id: :desc).second&.created_at&.to_date == Date.today
    current_streak = streak
    self.update!(longest_streak: current_streak) if current_streak > longest_streak
  end

  def league
    UsersLeague::LEAGUES.find { |league| total_experience.between?(league[:min_exp], league[:max_exp]) }
  end

  def league_name
    league[:name]
  end

  def rank
    Rank.call(self.id)[0]["rank"]
  end

  def assign_coupon_by_code
    return if coupon_code.blank?

    self.coupon = Coupon.find_by(code: coupon_code)

    if coupon.nil?
      errors.add(:coupon_code, :invalid_or_expired)
    end
  end

  private

  def create_stripe_customer
    Stripe::Customer.create(email: email)
  end

  def create_initial_daily_challenges
    challenge_factories = CreateDailyChallengesJob::CHALLENGE_FACTORIES.sample(3)
    challenge_date = Date.today
    challenge_factories.each do |factory|
      ChallengeCreatorService.new(factory, id, challenge_date).call
    end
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

    rules = [ /\d/, /[a-z]/, /[A-Z]/, /[[:^alnum:]]/, /.{8,}/ ]

    rules.each do |regex|
      errors.add(:password, "não atende aos requisitos de segurança") unless password.match?(regex)
    end
  end

  def safe_username
    return if username.blank?

    denylist = YAML.load_file(Rails.root.join("config", "denylist.yml"))["denylist"]
    normalized_username = normalize_special_characters(I18n.transliterate(username.downcase))

    denylist.each do |word|
      if normalized_username.include?(word)
        errors.add(:username, I18n.t("errors.messages.inappropriate_username"))
        break
      end
    end
  end

  def normalize_special_characters(word)
    substitutions = {
      "4" => "a", "3" => "e", "1" => "i", "0" => "o", "5" => "s", "7" => "t", "_" => "", "." => ""
    }

    substitutions.each do |char, letter|
      word = word.gsub(char, letter)
    end
    word
  end
end

class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :recoverable, :rememberable, :validatable,
         :trackable, :timeoutable, :confirmable, :lockable

  validates :full_name, presence: true

  has_many :submissions, dependent: :destroy

  def current_streak
    today = Date.today
    last_submission_date = submissions.where("DATE(created_at) < ?", today).order(created_at: :desc).pluck(:created_at).first&.to_date

    if last_submission_date.nil?
      streak = 0
      alert = "Ainda não há submissões."
    elsif last_submission_date == today - 1
      streak = 1
      alert = "Precisa submeter algo hoje para continuar com o streak ativo."
    else
      streak = 1
      current_date = last_submission_date - 1.day

      while submissions.exists?(created_at: current_date)
        streak += 1
        current_date -= 1.day
      end

      alert = nil
    end

    [streak, alert]
  end

  def admin?
    email.include?('@carrybits.com')
  end
end


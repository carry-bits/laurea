require "net/http"

class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :recoverable, :rememberable, :validatable,
         :trackable, :timeoutable, :confirmable, :lockable

  validates :full_name, presence: true

  has_many :submissions, dependent: :destroy

  after_create :notify_creation

  def admin?
    email.include?('@carrybits.com')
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

  def notify_creation
    if Rails.env.production?
      Net::HTTP.post URI("https://hooks.slack.com/services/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"),
                    { username: "laurea.io", icon_emoji: ":ghost:", text: "Contagem de usuários atualizada para *#{User.count}*! Boas-vindas *#{full_name.split.first} #{full_name.split.last[0].upcase}.*" }.to_json,
                    "Content-Type" => "application/json"
    end
  end
end

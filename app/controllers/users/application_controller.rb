module Users
  class ApplicationController < ActionController::Base
    include Pagy::Backend

    before_action :authenticate_user!
    before_action :set_streak

    private

    def set_streak
      user_id = current_user.id
      @submitted_today = Submission.where("user_id = ? AND DATE(created_at) = ?", user_id, Date.today).exists?

      streak_result = Submission.find_by_sql(["
        WITH daily_submissions AS (
          SELECT DISTINCT DATE(created_at) AS submission_date
          FROM submissions
          WHERE user_id = ?
        ),
        streaks AS (
          SELECT
            submission_date,
            DENSE_RANK() OVER (ORDER BY submission_date) -
            ROW_NUMBER() OVER (ORDER BY DATE(submissions.created_at, '-1 day')) AS streak_group
          FROM daily_submissions
          JOIN submissions ON DATE(submissions.created_at) = daily_submissions.submission_date
        )
        SELECT MAX(streak_count) AS streak_count
        FROM (
          SELECT COUNT(*) AS streak_count
          FROM streaks
          GROUP BY streak_group
        ) AS max_counts
      ", user_id]).first

      @streak = streak_result ? streak_result.streak_count.to_i : 0
    end
  end
end

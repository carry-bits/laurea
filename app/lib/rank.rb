class Rank
  def self.call(user_id = nil)
    query =
      <<~SQL
        WITH unique_correct_choices AS (
          SELECT users.id AS user_id,
                 users.username AS username,
                 questions.id AS question_id,
                 MAX(COALESCE(choices.score, 0)) AS score
          FROM users
          LEFT JOIN submissions ON users.id = submissions.user_id
          LEFT JOIN questions ON questions.id = submissions.question_id
          LEFT JOIN choices_submissions ON submissions.id = choices_submissions.submission_id
          LEFT JOIN choices ON choices_submissions.choice_id = choices.id
          GROUP BY users.id, users.username, questions.id
        ),
        ranked_scores AS (
          SELECT user_id, username, SUM(score) AS total_score, RANK() OVER (ORDER BY SUM(score) DESC) AS rank
          FROM unique_correct_choices
          GROUP BY user_id, username
          ORDER BY total_score DESC
        )
        SELECT * FROM ranked_scores
      SQL

    query += " WHERE user_id = #{user_id}" if user_id
    ActiveRecord::Base.connection.execute(query)
  end
end

class Rank
  def self.call(user_id = nil)
    query =
      <<~SQL
        WITH ranked_scores AS (
          SELECT id as user_id, username, total_experience, RANK() OVER (ORDER BY total_experience DESC) AS rank
          FROM Users
          ORDER BY total_experience DESC
        )
        SELECT * FROM ranked_scores
      SQL

    query += " WHERE user_id = #{user_id}" if user_id
    ActiveRecord::Base.connection.execute(query)
  end
end

class AddContestAttemptInSubmissions < ActiveRecord::Migration[7.1]
  def change
    add_reference :submissions, :contest_attempt, foreign_key: true
  end
end

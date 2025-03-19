class CreateChallengeProgresses < ActiveRecord::Migration[7.1]
  def change
    create_table :challenge_progresses do |t|
      t.references :challenge, foreign_key: true, null: false
      t.integer :done, null: false, default: 0
      t.integer :duration
      t.integer :initial_exp

      t.timestamps
    end
  end
end

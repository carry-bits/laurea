class CreateChallengeProgresses < ActiveRecord::Migration[7.1]
  def change
    create_table :challenge_progresses do |t|
      t.references :challenge, foreign_key: true, null: false
<<<<<<< HEAD
      t.integer :done
=======
      t.integer :done, null: false, default: 0
>>>>>>> 028d035 (fix: deleted some locales, included index and null false in migration and changed association in model)
      t.integer :duration
      t.integer :initial_exp

      t.timestamps
    end
  end
end

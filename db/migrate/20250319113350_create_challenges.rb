class CreateChallenges < ActiveRecord::Migration[7.1]
  def change
    create_table :challenges do |t|
      t.references :user, foreign_key: true, null: false
      t.date :date, index: true, null: false
      t.string :type, null: false
      t.integer :goal, null: false
      t.integer :subject
      t.integer :time_limit
      t.integer :min_acceptance_rate
      t.integer :max_acceptance_rate

      t.timestamps
    end
  end
end

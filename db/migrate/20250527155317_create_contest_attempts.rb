class CreateContestAttempts < ActiveRecord::Migration[7.1]
  def change
    create_table :contest_attempts do |t|
      t.references :user, null: false, foreign_key: true
      t.references :contest, null: false, foreign_key: true

      t.timestamps
    end
  end
end

class CreateExperienceGains < ActiveRecord::Migration[7.1]
  def change
    create_table :experience_gains do |t|
      t.references :user, null: false, foreign_key: true
      t.references :submission, null: false, foreign_key: true
      t.string :type
      t.integer :value
      t.boolean :first_time
      t.integer :duration

      t.timestamps
    end
  end
end

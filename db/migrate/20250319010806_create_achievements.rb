class CreateAchievements < ActiveRecord::Migration[7.1]
  def change
    create_table :achievements do |t|
      t.string :type, null: false
      t.string :name, null: false
      t.text :description, null: false
      t.integer :level, null: false
      t.integer :score, null: false

      t.timestamps
    end
  end
end

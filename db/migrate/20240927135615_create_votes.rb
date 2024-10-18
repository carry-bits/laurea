class CreateVotes < ActiveRecord::Migration[7.1]
  def change
    create_table :votes do |t|
      t.references :user, foreign_key: true, null: false
      t.references :solution, foreign_key: true, null: false
      t.integer :action, null: false
      t.timestamps
    end
  end
end

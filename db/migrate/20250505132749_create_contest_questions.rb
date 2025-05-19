class CreateContestQuestions < ActiveRecord::Migration[7.1]
  def change
    create_table :contest_questions do |t|
      t.references :contest, null: false, foreign_key: true
      t.references :question, null: false, foreign_key: true
      t.integer :order, null: false

      t.timestamps
    end

    add_index :contest_questions, [ :contest_id, :question_id ], unique: true
  end
end

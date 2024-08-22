class CreateFavoriteQuestions < ActiveRecord::Migration[7.1]
  def change
    create_table :favorite_questions do |t|
      t.references :user, null: false, foreign_key: true
      t.references :question, null: false, foreign_key: true

      t.timestamps
    end

    add_index :favorite_questions, [:user_id, :question_id], unique: true
  end
end

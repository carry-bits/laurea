class RemoveIndexFromFavoriteQuestions < ActiveRecord::Migration[7.1]
  def change
    remove_index :favorite_questions, column: [ :user_id, :question_id ]
  end
end

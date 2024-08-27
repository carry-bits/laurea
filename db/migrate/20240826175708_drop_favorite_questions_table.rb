class DropFavoriteQuestionsTable < ActiveRecord::Migration[7.1]
  def change
    drop_table :favorite_questions
  end
end

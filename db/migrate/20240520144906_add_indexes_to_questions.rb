class AddIndexesToQuestions < ActiveRecord::Migration[7.1]
  def change
    add_index :questions, :title
  end
end

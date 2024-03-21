class AddTitleToQuestions < ActiveRecord::Migration[7.1]
  def change
    add_column :questions, :title, :string, null: false
  end
end

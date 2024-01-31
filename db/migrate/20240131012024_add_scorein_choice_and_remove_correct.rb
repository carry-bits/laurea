class AddScoreinChoiceAndRemoveCorrect < ActiveRecord::Migration[7.1]
  def change
    add_column :choices, :score, :integer
    remove_column :choices, :correct, :boolean
  end
end

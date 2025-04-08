class AddAboutMeToUsers < ActiveRecord::Migration[7.1]
  def change
    add_column :users, :about_me, :text
    add_column :users, :best_streak, :integer
  end
end

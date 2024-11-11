class AddTotalExperienceToUsers < ActiveRecord::Migration[7.1]
  def change
    add_column :users, :total_experience, :integer
  end
end

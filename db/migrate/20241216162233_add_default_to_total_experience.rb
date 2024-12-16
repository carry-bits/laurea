class AddDefaultToTotalExperience < ActiveRecord::Migration[7.1]
  def change
    change_column_default :users, :total_experience, 0
  end
end

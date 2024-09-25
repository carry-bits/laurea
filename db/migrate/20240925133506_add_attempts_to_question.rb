class AddAttemptsToQuestion < ActiveRecord::Migration[7.1]
  def change
    add_column :questions, :total_attempts, :integer, default: 0
    add_column :questions, :correct_attempts, :integer, default: 0
  end
end

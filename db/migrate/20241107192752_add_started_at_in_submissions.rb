class AddStartedAtInSubmissions < ActiveRecord::Migration[7.1]
  def change
    add_column :submissions, :started_at, :datetime
  end
end

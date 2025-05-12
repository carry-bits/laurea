class AddContestIdToSubmissions < ActiveRecord::Migration[7.1]
  def change
    add_reference :submissions, :contest, foreign_key: true
  end
end

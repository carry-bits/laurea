class AddUniqueIndexToFavoriteSubjectsUsers < ActiveRecord::Migration[7.1]
  def change
    add_index :favorite_subjects_users, [:user_id, :favorite_subject_id], unique: true, name: "index_unique_fav_subjects_users"
  end
end

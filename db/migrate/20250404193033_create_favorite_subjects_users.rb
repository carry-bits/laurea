class CreateFavoriteSubjectsUsers < ActiveRecord::Migration[7.1]
  def change
    create_table :favorite_subjects_users, id: false do |t|
      t.belongs_to :user
      t.belongs_to :favorite_subject

      t.timestamps
    end
  end
end

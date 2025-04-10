class CreateFavoriteSubjects < ActiveRecord::Migration[7.1]
  def change
    create_table :favorite_subjects do |t|
      t.string :name

      t.timestamps
    end
  end
end

class CreateTagKeys < ActiveRecord::Migration[7.1]
  def change
    create_table :tag_keys do |t|
      t.string :key, null: false
      t.timestamps
    end
  end
end

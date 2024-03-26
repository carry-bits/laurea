class UpdateTags < ActiveRecord::Migration[7.1]
  def change
    remove_column :tags, :key, :string
    remove_column :tags, :value, :string

    add_reference :tags, :tag_key, foreign_key: true, null: false
    add_reference :tags, :tag_value, foreign_key: true, null: false
  end
end

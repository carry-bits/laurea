class AddTagKeyAndTagValueToTags < ActiveRecord::Migration[7.1]
  def change
    change_column_null :tags, :tag_key_id, true
    change_column_null :tags, :tag_value_id, true
    add_column :tags, :key, :string
    add_column :tags, :value, :string

    add_index :tags, :key
    add_index :tags, :value
  end
end

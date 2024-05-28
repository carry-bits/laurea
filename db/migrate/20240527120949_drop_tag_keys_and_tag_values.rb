class DropTagKeysAndTagValues < ActiveRecord::Migration[7.1]
  def change
    remove_column :tags, :tag_key_id
    remove_column :tags, :tag_value_id

    drop_table :tag_keys
    drop_table :tag_values
  end
end

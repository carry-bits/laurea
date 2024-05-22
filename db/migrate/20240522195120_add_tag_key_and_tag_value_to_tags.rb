class AddTagKeyAndTagValueToTags < ActiveRecord::Migration[7.1]
  def change
    add_column :tags, :tag_key, :string, null: false, index: true
    add_column :tags, :tag_value, :string, null: false, index: true
  end
end

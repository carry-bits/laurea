class CreateTagValues < ActiveRecord::Migration[7.1]
  def change
    create_table :tag_values do |t|
      t.string :value, null: false
      t.timestamps
    end
  end
end

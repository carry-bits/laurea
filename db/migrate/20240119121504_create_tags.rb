class CreateTags < ActiveRecord::Migration[7.1]
  def change
    create_table :tags do |t|
      t.string :key
      t.string :value
      t.references :taggable, polymorphic: true

      t.timestamps
    end
  end
end

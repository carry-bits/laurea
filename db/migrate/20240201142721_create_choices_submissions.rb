class CreateChoicesSubmissions < ActiveRecord::Migration[7.1]
  def change
    create_table :choices_submissions do |t|
      t.belongs_to :choice
      t.belongs_to :submission
      t.timestamps
    end
  end
end

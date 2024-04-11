class AddIdentifierToChoice < ActiveRecord::Migration[7.1]
  def change
    add_column :choices, :identifier, :string
  end
end

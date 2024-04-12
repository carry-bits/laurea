class AddIdentifierToChoices < ActiveRecord::Migration[7.1]
  def change
    add_column :choices, :identifier, :string, null: false, default: ""

    change_column_default :choices, :identifier, nil
  end
end

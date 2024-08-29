class ChangeCityIdNullConstraintInUsers < ActiveRecord::Migration[7.1]
  def change
    change_column_null :users, :city_id, true
  end
end

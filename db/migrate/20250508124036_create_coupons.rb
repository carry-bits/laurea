class CreateCoupons < ActiveRecord::Migration[7.1]
  def change
    create_table :coupons do |t|
      t.string :name, null: false
      t.string :code, null: false
      t.string :stripe_coupon_id, null: false
      t.boolean :active, default: true, null: false

      t.timestamps
    end
    add_index :coupons, :code, unique: true
  end
end

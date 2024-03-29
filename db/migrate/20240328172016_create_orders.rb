class CreateOrders < ActiveRecord::Migration[7.0]
  def change
    create_table :orders do |t|
      t.string :name, null: false, default: ""
      t.string :order_type, null: false, default: ""

      t.timestamps
    end
  end
end

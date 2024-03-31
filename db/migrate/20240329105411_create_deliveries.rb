class CreateDeliveries < ActiveRecord::Migration[7.0]
  def change
    create_table :deliveries do |t|
      t.date :order_date, null: false, default: ""
      t.string :description, null: false, default: ""
      t.references :order, foreign_key: true

      t.timestamps
    end
    add_index :deliveries, :order_date, unique: true
  end
end

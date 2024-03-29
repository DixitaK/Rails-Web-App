class CreateDeliveries < ActiveRecord::Migration[7.0]
  def change
    create_table :deliveries do |t|
      t.date :date, null: false, default: ""
      t.string :description, null: false, default: ""

      t.timestamps
    end
  end
end

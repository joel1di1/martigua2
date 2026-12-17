# frozen_string_literal: true

class AddHelloassoCheckoutTables < ActiveRecord::Migration[8.1]
  def change
    add_column :shop_products, :price_cents, :integer

    create_table :shop_orders do |t|
      t.references :user, null: true, foreign_key: { on_delete: :nullify }
      t.string :reference, null: false
      t.string :public_token, null: false
      t.string :buyer_first_name, null: false
      t.string :buyer_last_name, null: false
      t.string :buyer_email, null: false
      t.integer :total_cents, null: false, default: 0
      t.string :status, null: false, default: 'pending'
      t.string :helloasso_checkout_intent_id
      t.string :helloasso_order_id
      t.datetime :paid_at
      t.datetime :delivered_at

      t.timestamps
    end

    add_index :shop_orders, :reference, unique: true
    add_index :shop_orders, :public_token, unique: true
    add_index :shop_orders, :helloasso_checkout_intent_id, unique: true
    add_index :shop_orders, :status

    create_table :shop_order_items do |t|
      t.references :shop_order, null: false, foreign_key: { on_delete: :cascade }
      t.references :shop_product, null: true, foreign_key: { on_delete: :nullify }
      t.string :product_name, null: false
      t.string :color
      t.string :size
      t.integer :quantity, null: false, default: 1
      t.integer :unit_price_cents, null: false

      t.timestamps
    end
  end
end

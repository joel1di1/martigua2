# frozen_string_literal: true

class CreateShopProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :shop_products do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.string :price
      t.text :description
      t.string :colors
      t.string :sizes
      t.string :buy_url
      t.integer :position, null: false, default: 0
      t.boolean :available, null: false, default: true

      t.timestamps
    end

    add_index :shop_products, :slug, unique: true
    add_index :shop_products, %i[available position]
  end
end

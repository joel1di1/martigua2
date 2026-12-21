# frozen_string_literal: true

class AddPlayerToShopOrders < ActiveRecord::Migration[8.1]
  def change
    change_table :shop_orders, bulk: true do |t|
      t.string :player_name
      t.string :player_category
    end
  end
end

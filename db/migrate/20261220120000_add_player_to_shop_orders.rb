# frozen_string_literal: true

class AddPlayerToShopOrders < ActiveRecord::Migration[8.1]
  def change
    # Safe: only adds nullable columns, no default, no rewrite
    safety_assured do
      change_table :shop_orders, bulk: true do |t|
        t.string :player_name
        t.string :player_category
      end
    end
  end
end

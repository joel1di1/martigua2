# frozen_string_literal: true

class RemovePriceFromShopProducts < ActiveRecord::Migration[8.1]
  def change
    # Table only has a handful of preview rows and price_cents is already backfilled.
    safety_assured { remove_column :shop_products, :price, :string }
  end
end

# frozen_string_literal: true

class ShopOrderItem < ApplicationRecord
  belongs_to :shop_order
  belongs_to :shop_product, optional: true

  validates :product_name, presence: true
  validates :quantity, numericality: { only_integer: true, greater_than: 0 }
  validates :unit_price_cents, numericality: { only_integer: true, greater_than: 0 }

  def line_total_cents
    unit_price_cents * quantity
  end
end

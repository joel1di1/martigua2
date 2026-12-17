# frozen_string_literal: true

class ShopCart
  SESSION_KEY = :shop_cart

  LineItem = Data.define(:index, :product, :color, :size, :quantity, :unit_price_cents) do
    def line_total_cents
      unit_price_cents * quantity
    end
  end

  def initialize(session)
    @session = session
  end

  def add(product_id:, color: nil, size: nil, quantity: 1)
    qty = quantity.to_i
    return if qty <= 0

    entry = raw_entries.find do |e|
      e['product_id'] == product_id.to_i && e['color'].to_s == color.to_s && e['size'].to_s == size.to_s
    end

    if entry
      entry['quantity'] = [entry['quantity'].to_i + qty, 99].min
    else
      raw_entries << {
        'product_id' => product_id.to_i,
        'color' => color.to_s.strip.presence,
        'size' => size.to_s.strip.presence,
        'quantity' => [qty, 99].min
      }
    end
  end

  def update_quantity(index, quantity)
    idx = index.to_i
    return unless idx.between?(0, raw_entries.length - 1)

    qty = quantity.to_i
    if qty <= 0
      raw_entries.delete_at(idx)
    else
      raw_entries[idx]['quantity'] = [qty, 99].min
    end
  end

  def remove(index)
    idx = index.to_i
    raw_entries.delete_at(idx) if idx.between?(0, raw_entries.length - 1)
  end

  def clear!
    @session[SESSION_KEY] = []
  end

  def items
    return [] if raw_entries.empty?

    products = ShopProduct.available.with_attached_photos.where(id: raw_entries.pluck('product_id')).index_by(&:id)
    raw_entries.each_with_index.filter_map do |entry, idx|
      product = products[entry['product_id']]
      next if product.blank? || product.price_cents.to_i <= 0

      LineItem.new(
        index: idx,
        product:,
        color: entry['color'],
        size: entry['size'],
        quantity: entry['quantity'].to_i,
        unit_price_cents: product.price_cents
      )
    end
  end

  def total_cents
    items.sum(&:line_total_cents)
  end

  def total_quantity
    raw_entries.sum { |e| e['quantity'].to_i }
  end

  delegate :empty?, to: :items

  private

  def raw_entries
    @session[SESSION_KEY] ||= []
  end
end

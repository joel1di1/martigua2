# frozen_string_literal: true

class ShopProduct < ApplicationRecord
  has_many_attached :photos do |attachable|
    attachable.variant :card, resize_to_fill: [640, 480]
    attachable.variant :detail, resize_to_limit: [1200, 1200]
    attachable.variant :thumb, resize_to_fill: [160, 160]
  end

  before_validation :assign_slug
  before_validation :sync_price_cents

  validates :name, presence: true
  validates :slug, presence: true, uniqueness: true
  validates :position, numericality: { only_integer: true }
  validates :price_cents, numericality: { only_integer: true, greater_than_or_equal_to: 0 }, allow_nil: true
  validate :buy_url_scheme

  scope :available, -> { where(available: true) }
  scope :ordered, -> { order(:position, :id) }

  def self.parse_price_cents(raw)
    return nil if raw.blank?

    cleaned = raw.to_s.tr(',', '.').gsub(/[^\d.]/, '')
    return nil if cleaned.blank?

    (BigDecimal(cleaned) * 100).round
  rescue ArgumentError
    nil
  end

  def display_price
    return price if price.present?
    return nil if price_cents.blank?

    euros = price_cents / 100.0
    format(euros == euros.to_i ? '%d €' : '%.2f €', euros).tr('.', ',')
  end

  def colors_list
    split_list(colors)
  end

  def sizes_list
    split_list(sizes)
  end

  def safe_buy_url
    return nil if buy_url.blank?

    uri = URI.parse(buy_url.strip)
    %w[http https].include?(uri.scheme) ? buy_url.strip : nil
  rescue URI::InvalidURIError
    nil
  end

  def move!(direction)
    ordered = ShopProduct.ordered.to_a
    idx = ordered.index(self)
    return if idx.nil?

    target = direction.to_s == 'up' ? idx - 1 : idx + 1
    return if target.negative? || target >= ordered.size

    ordered[idx], ordered[target] = ordered[target], ordered[idx]
    ShopProduct.transaction do
      ordered.each_with_index do |product, i|
        product.update!(position: i + 1) if product.position != i + 1
      end
    end
  end

  private

  def assign_slug
    return if slug.present? || name.blank?

    base = name.parameterize
    candidate = base
    counter = 2
    while ShopProduct.where.not(id:).exists?(slug: candidate)
      candidate = "#{base}-#{counter}"
      counter += 1
    end
    self.slug = candidate
  end

  def split_list(raw)
    raw.to_s.split(/[;,]/).map(&:strip).compact_blank
  end

  def buy_url_scheme
    return if buy_url.blank?
    return if safe_buy_url.present?

    errors.add(:buy_url, 'doit commencer par https://')
  end

  def sync_price_cents
    return if price.blank?
    return unless price_cents.blank? || will_save_change_to_price?

    self.price_cents = self.class.parse_price_cents(price)
  end
end

# frozen_string_literal: true

class ShopProduct < ApplicationRecord
  has_many_attached :photos do |attachable|
    attachable.variant :card, resize_to_fill: [640, 480]
    attachable.variant :detail, resize_to_limit: [1200, 1200]
    attachable.variant :thumb, resize_to_fill: [160, 160]
  end

  before_validation :assign_slug

  validates :name, presence: true
  validates :slug, presence: true, uniqueness: true
  validates :position, numericality: { only_integer: true }
  validate :buy_url_scheme

  scope :available, -> { where(available: true) }
  scope :ordered, -> { order(:position, :id) }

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

    errors.add(:buy_url, 'doit commencer par http:// ou https://')
  end
end

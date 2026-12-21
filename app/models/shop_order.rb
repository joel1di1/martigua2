# frozen_string_literal: true

class ShopOrder < ApplicationRecord
  STATUSES = %w[pending paid failed cancelled].freeze

  belongs_to :user, optional: true
  has_many :items, class_name: 'ShopOrderItem', dependent: :destroy

  before_validation :assign_reference_and_token, on: :create

  validates :reference, presence: true, uniqueness: true
  validates :public_token, presence: true, uniqueness: true
  validates :buyer_first_name, presence: true
  validates :buyer_last_name, presence: true
  validates :buyer_email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  # on: :create so orders placed before these fields existed can still be marked paid/delivered
  validates :player_name, :player_category, presence: true, on: :create
  validates :total_cents, numericality: { only_integer: true, greater_than: 0 }
  validates :status, inclusion: { in: STATUSES }

  scope :recent, -> { order(created_at: :desc) }
  scope :paid, -> { where(status: 'paid') }

  def paid?
    status == 'paid'
  end

  def delivered?
    delivered_at.present?
  end

  def buyer_name
    "#{buyer_first_name} #{buyer_last_name}".strip
  end

  def formatted_total
    self.class.format_cents(total_cents)
  end

  def summary_label
    parts = items.map do |item|
      details = [item.color, item.size].compact_blank.join(' / ')
      label = "#{item.quantity}x #{item.product_name}"
      details.present? ? "#{label} (#{details})" : label
    end
    "Boutique Martigua (#{reference}) : #{parts.join(', ')}".truncate(250)
  end

  def mark_paid!(helloasso_order_id: nil)
    newly_paid = false
    with_lock do
      return false if paid?

      update!(
        status: 'paid',
        paid_at: Time.current,
        helloasso_order_id: helloasso_order_id.presence || self.helloasso_order_id
      )
      newly_paid = true
    end

    ShopOrderMailer.confirmation(self).deliver_later if newly_paid && defined?(ShopOrderMailer)
    newly_paid
  end

  def mark_delivered!
    update!(delivered_at: Time.current)
  end

  def self.format_cents(cents)
    euros = cents.to_i / 100.0
    format(euros == euros.to_i ? '%d €' : '%.2f €', euros).tr('.', ',')
  end

  def self.to_csv(orders)
    header = %w[Référence Date Statut Remis Prénom Nom Email Joueur Catégorie Article Couleur Taille Quantité PrixUnitaire TotalCommande]
    rows = [header]
    orders.each do |order|
      order.items.each do |item|
        rows << [
          order.reference, order.created_at.iso8601, order.status, order.delivered? ? 'Oui' : 'Non',
          order.buyer_first_name, order.buyer_last_name, order.buyer_email, order.player_name, order.player_category,
          item.product_name, item.color, item.size, item.quantity,
          format_cents(item.unit_price_cents), order.formatted_total
        ]
      end
    end
    csv = rows.map { |row| row.map { |v| %("#{v.to_s.gsub('"', '""').gsub(/\r?\n/, ' ')}") }.join(';') }.join("\n")
    "\uFEFF#{csv}\n"
  end

  private

  def assign_reference_and_token
    self.public_token ||= SecureRandom.urlsafe_base64(24)
    return if reference.present?

    loop do
      candidate = "MTG-#{Time.zone.today.year}-#{SecureRandom.alphanumeric(5).upcase}"
      unless ShopOrder.exists?(reference: candidate)
        self.reference = candidate
        break
      end
    end
  end
end

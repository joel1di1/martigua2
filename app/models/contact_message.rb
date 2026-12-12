# frozen_string_literal: true

class ContactMessage < ApplicationRecord
  belongs_to :handled_by, class_name: 'User', optional: true

  validates :email, presence: true
  validates :subject, presence: true
  validates :body, presence: true

  scope :recent, -> { order(created_at: :desc) }
  scope :unhandled, -> { where(handled_at: nil) }
  scope :handled, -> { where.not(handled_at: nil) }

  def handled?
    handled_at.present?
  end

  def sender_name
    [first_name, last_name].compact_blank.join(' ').presence || email
  end

  def mark_handled!(user)
    update!(handled_at: Time.current, handled_by: user)
  end

  def self.to_csv(messages)
    header = ['Date', 'Prénom', 'Nom', 'Email', 'Objet', 'Message', 'Traité', 'Traité par', 'Traité le']
    rows = [header] + messages.map do |msg|
      [
        msg.created_at.iso8601, msg.first_name, msg.last_name, msg.email, msg.subject,
        msg.body, msg.handled? ? 'Oui' : 'Non', msg.handled_by&.short_name, msg.handled_at&.iso8601
      ]
    end
    csv = rows.map { |row| row.map { |v| %("#{v.to_s.gsub('"', '""').gsub(/\r?\n/, ' ')}") }.join(';') }.join("\n")
    "\uFEFF#{csv}\n"
  end
end

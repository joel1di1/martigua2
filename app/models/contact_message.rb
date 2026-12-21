# frozen_string_literal: true

class ContactMessage < ApplicationRecord
  belongs_to :handled_by, class_name: 'User', optional: true

  MIN_FILL_SECONDS = 3

  validates :email, presence: true, length: { maximum: 254 }, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :first_name, :last_name, length: { maximum: 100 }
  validates :subject, presence: true, length: { maximum: 200 }
  validates :body, presence: true, length: { maximum: 5000 }
  validates :nonce, uniqueness: true, allow_nil: true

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

  # Signed one-time token embedded in the public form: proves the form was displayed
  # (and not too quickly submitted) before accepting a message.
  def self.form_token
    form_token_verifier.generate([SecureRandom.uuid, Time.current.to_i], expires_in: 72.hours)
  end

  # Returns the token's nonce, or nil when the token is missing, forged, expired or submitted too fast.
  def self.nonce_from_form_token(token)
    nonce, shown_at = form_token_verifier.verified(token.to_s)
    nonce if shown_at.is_a?(Integer) && Time.current.to_i - shown_at >= MIN_FILL_SECONDS
  end

  def self.form_token_verifier
    Rails.application.message_verifier(:contact_form)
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

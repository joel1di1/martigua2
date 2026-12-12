# frozen_string_literal: true

class ClubAnnouncement < ApplicationRecord
  belongs_to :author, class_name: 'User', optional: true

  validates :title, presence: true
  validates :body, presence: true

  scope :recent, -> { order(created_at: :desc) }

  def self.unseen_for(user)
    return nil if user.blank?

    latest = recent.first
    return nil if latest.blank?
    return latest if user.last_announcement_seen_at.blank?

    latest.created_at > user.last_announcement_seen_at ? latest : nil
  end
end

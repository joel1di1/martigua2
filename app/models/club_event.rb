# frozen_string_literal: true

class ClubEvent < ApplicationRecord
  CATEGORIES = ['Soirée', 'Journée du club', 'Forum des assos', 'Tournoi', 'AG', 'Autre'].freeze

  belongs_to :author, class_name: 'User', optional: true

  validates :title, presence: true
  validates :starts_at, presence: true

  scope :upcoming, -> { where(starts_at: Time.zone.today.beginning_of_day..).order(starts_at: :asc) }
end

# frozen_string_literal: true

class NewsArticle < ApplicationRecord
  CATEGORIES = %w[Club Match Résultat Boutique Événement Formation Équipes].freeze

  belongs_to :author, class_name: 'User', optional: true

  has_one_attached :photo do |attachable|
    attachable.variant :card, resize_to_fill: [640, 360]
    attachable.variant :hero, resize_to_limit: [1200, 720]
  end

  validates :title, presence: true
  validates :body, presence: true
  validates :published_at, presence: true

  before_validation :default_published_at, on: :create

  scope :published, -> { where(published_at: ..Time.current).order(published_at: :desc) }
  scope :by_category, ->(cat) { cat.present? ? where(category: cat) : all }

  private

  def default_published_at
    self.published_at ||= Time.current
  end
end

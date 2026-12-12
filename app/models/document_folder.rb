# frozen_string_literal: true

class DocumentFolder < ApplicationRecord
  has_many :club_documents, dependent: :nullify

  validates :name, presence: true, uniqueness: { case_sensitive: false }

  scope :ordered, -> { order(:name) }
  scope :visible_to, ->(user) { user&.editorial_manager? ? all : where(private: false) }
end

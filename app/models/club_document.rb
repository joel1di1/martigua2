# frozen_string_literal: true

class ClubDocument < ApplicationRecord
  MAX_FILE_SIZE = 10.megabytes

  belongs_to :document_folder, optional: true
  belongs_to :uploaded_by, class_name: 'User', optional: true

  has_one_attached :file

  before_validation :default_title_from_file

  validates :title, presence: true
  validate :file_presence_and_size

  scope :ordered, -> { order(:title) }
  scope :visible_to, ->(user) { user&.editorial_manager? ? all : where(private: false) }

  def admins_only?
    private? || document_folder&.private? || false
  end

  def accessible_by?(user)
    return false if user.blank?
    return user.editorial_manager? if admins_only?

    true
  end

  def extension
    return '' unless file.attached?

    File.extname(file.filename.to_s).delete_prefix('.').upcase
  end

  private

  def default_title_from_file
    return if title.present? || !file.attached?

    self.title = file.filename.base
  end

  def file_presence_and_size
    unless file.attached?
      errors.add(:file, 'doit être joint')
      return
    end

    return if file.blob.byte_size <= MAX_FILE_SIZE

    errors.add(:file, 'est trop volumineux (maximum 10 Mo)')
  end
end

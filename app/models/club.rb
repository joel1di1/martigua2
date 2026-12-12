# frozen_string_literal: true

class Club < ApplicationRecord
  validates :name, presence: true

  has_many :sections, inverse_of: :club, dependent: :destroy
  has_many :duty_tasks, inverse_of: :club, dependent: :destroy
  has_many :club_admin_roles, dependent: :destroy
  has_many :admins, -> { where(club_admin_roles: { name: ClubAdminRole::ADMIN }) },
           through: :club_admin_roles, source: :user

  def add_admin!(user)
    ClubAdminRole.create! club: self, user: user, name: ClubAdminRole::ADMIN unless user.admin_of?(self)
  end

  def to_s
    name
  end

  def to_param
    "#{id}-#{name}"
  end
end

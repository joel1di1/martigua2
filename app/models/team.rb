# frozen_string_literal: true

class Team < ApplicationRecord
  belongs_to :club

  has_many :team_sections, dependent: :destroy, inverse_of: :team
  has_many :sections, through: :team_sections, inverse_of: :teams

  has_many :enrolled_team_championships, dependent: :destroy
  has_many :championships, through: :enrolled_team_championships

  validates :name, presence: true

  # [team, match] for each section team playing that day; a team playing twice gets its last match
  def self.team_with_match_on(day, section)
    matches = day.matches.includes(:local_team, :visitor_team, :location, :championship).to_a
    section.teams.to_a.uniq.filter_map do |team|
      match = matches.rfind { |m| [m.local_team_id, m.visitor_team_id].include?(team.id) }
      [team, match] if match
    end
  end

  def full_name
    "#{name} - [#{club.name}]"
  end

  def matches
    Match.where(local_team: self).or(Match.where(visitor_team: self))
  end
end

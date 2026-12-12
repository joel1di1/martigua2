# frozen_string_literal: true

class EditorialAgenda
  Item = Struct.new(:kind, :date, :title, :subtitle, :badge, keyword_init: true)

  def self.upcoming_items(limit: 8, club: main_club)
    items = upcoming_matches(limit:, club:).map { |match| build_match_item(match) }
    items += ClubEvent.upcoming.limit(limit).map { |event| build_event_item(event) }
    items.sort_by { |item| item.date&.to_time || Time.zone.at(0) }.first(limit)
  end

  def self.upcoming_matches(limit: 8, club: main_club)
    club_team_ids = club_team_ids_for(club)
    return Match.none if club_team_ids.blank?

    Match.join_day
         .includes(:local_team, :visitor_team, :location, :championship, :day)
         .where('COALESCE(start_datetime, days.period_start_date) >= ?', Time.zone.today)
         .where('local_team_id IN (?) OR visitor_team_id IN (?)', club_team_ids, club_team_ids)
         .date_ordered
         .limit(limit)
  end

  def self.main_club
    club_id = ENV['MAIN_CLUB_ID'].presence
    return Club.find_by(id: club_id) if club_id.present?

    Club.find_by(id: 1) || Club.joins(:sections).first
  end

  def self.club_team_ids_for(club)
    scope = TeamSection.joins(:section)
    scope = scope.where(sections: { club_id: club.id }) if club.present?
    scope.distinct.pluck(:team_id)
  end

  def self.build_match_item(match)
    parts = []
    parts << match.location.name if match.location.present?
    parts << match.start_datetime.strftime('%Hh%M') if match.start_datetime.present?

    Item.new(
      kind: :match,
      date: match.calculated_start_datetime,
      title: "#{match.local_team.name} vs #{match.visitor_team.name}",
      subtitle: parts.join(' · ').presence || match.day&.name,
      badge: match.championship.name
    )
  end

  def self.build_event_item(event)
    parts = []
    parts << event.location if event.location.present?
    parts << event.starts_at.strftime('%Hh%M')

    Item.new(
      kind: :event,
      date: event.starts_at,
      title: event.title,
      subtitle: parts.join(' · '),
      badge: event.category.presence || 'Événement'
    )
  end
end

# frozen_string_literal: true

class EditorialAgenda
  Item = Struct.new(:kind, :starts_at, :title, :subtitle, :badge, keyword_init: true)
  CALCULATED_DATE_SQL = 'COALESCE(start_datetime, days.period_start_date)'

  # Returns [saturday, items] for the weekend to display: the current/upcoming one,
  # or the next weekend with matches when it has neither matches nor events.
  def self.weekend_items(club: main_club)
    saturday = saturday_for(Time.zone.today)
    matches = weekend_matches(saturday, club:).to_a
    events = weekend_events(saturday).to_a

    if matches.empty? && events.empty?
      next_saturday = next_weekend_with_matches(saturday, club:)
      if next_saturday
        saturday = next_saturday
        matches = weekend_matches(saturday, club:).to_a
        events = weekend_events(saturday).to_a
      end
    end

    items = matches.map { |match| build_match_item(match) } + events.map { |event| build_event_item(event) }
    [saturday, items.sort_by { |item| item.starts_at ? [0, item.starts_at] : [1, Time.zone.at(0)] }]
  end

  def self.saturday_for(date)
    date.sunday? ? date.yesterday : date.end_of_week(:sunday)
  end

  def self.weekend_range(saturday)
    saturday.beginning_of_day..(saturday + 1).end_of_day
  end

  def self.club_matches(club)
    club_team_ids = club_team_ids_for(club)
    return Match.none if club_team_ids.blank?

    Match.join_day
         .includes(:local_team, :visitor_team, :location, :day)
         .where('local_team_id IN (?) OR visitor_team_id IN (?)', club_team_ids, club_team_ids)
  end

  def self.weekend_matches(saturday, club: main_club)
    range = weekend_range(saturday)
    club_matches(club).where("#{CALCULATED_DATE_SQL} BETWEEN ? AND ?", range.begin, range.end)
  end

  def self.weekend_events(saturday)
    ClubEvent.where(starts_at: weekend_range(saturday))
  end

  def self.next_weekend_with_matches(saturday, club:)
    loop do
      next_match = club_matches(club).where("#{CALCULATED_DATE_SQL} > ?", weekend_range(saturday).end)
                                     .order(Arel.sql(CALCULATED_DATE_SQL)).first
      return nil if next_match.nil?

      # A weekday match points to the following weekend, which may itself be empty.
      saturday = saturday_for(next_match.calculated_start_datetime.to_date)
      return saturday if weekend_matches(saturday, club:).exists?
    end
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
    Item.new(
      kind: :match,
      starts_at: match.start_datetime,
      title: "#{match.local_team.name} vs #{match.visitor_team.name}",
      subtitle: match.location&.name
    )
  end

  def self.build_event_item(event)
    Item.new(
      kind: :event,
      starts_at: event.starts_at,
      title: event.title,
      subtitle: event.location.presence,
      badge: event.category.presence || 'Événement'
    )
  end
end

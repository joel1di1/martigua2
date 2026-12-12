# frozen_string_literal: true

class EditorialAgenda
  def self.upcoming_matches(limit: 8)
    club_team_ids = TeamSection.distinct.pluck(:team_id)
    return Match.none if club_team_ids.blank?

    Match.join_day
         .includes(:local_team, :visitor_team, :location, :championship, :day)
         .where('COALESCE(start_datetime, days.period_start_date) >= ?', Time.zone.today)
         .where('local_team_id IN (?) OR visitor_team_id IN (?)', club_team_ids, club_team_ids)
         .date_ordered
         .limit(limit)
  end
end

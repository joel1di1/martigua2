# frozen_string_literal: true

# Mock data shaped like production: one club with 3 sections, teams enrolled in championships,
# played and upcoming matches with availabilities and selections, trainings with presences.
# Load: bin/rails db:seed    Start over: bin/rails db:reset
# Login: admin@example.com / password (super admin, club admin, coach of every section)
#        any other user: <first>.<last>@example.com / password
abort 'db/seeds.rb is mock data, development only' unless Rails.env.development?
abort 'Mock data already loaded, run bin/rails db:reset to start over' if User.exists?(email: 'admin@example.com')

rng = Random.new(42)
monday = Time.zone.now.beginning_of_week

MEN = %w[Lucas Hugo Louis Jules Léo Gabriel Arthur Nathan Théo Raphaël Adam Maël Paul Tom Noah Sacha Victor Enzo].freeze
WOMEN = %w[Emma Léa Chloé Manon Camille Inès Jade Louise Alice Lina Zoé Clara Anna Julia Romane Lou].freeze
LAST_NAMES = %w[Martin Bernard Dubois Thomas Robert Richard Petit Durand Leroy Moreau Simon Laurent
                Lefebvre Michel Garcia David Bertrand Roux Vincent Fournier].freeze
OPPONENTS = ['US Ivry', 'Paris 13 HB', 'AS Fontenay', 'CSM Puteaux', 'HBC Nanterre', 'Villemomble HB'].freeze
# slots: [weekday offset from Monday, hour]; kickoff: Saturday hour of the first team
SECTIONS = [
  { name: 'Seniors Masculins', gender: :m, players: 26, coaches: 2, slots: [[1, 20], [3, 20]], kickoff: 20,
    teams: [['SM1', 'Excellence Départementale'], ['SM2', 'Honneur Départementale']] },
  { name: 'Seniors Féminines', gender: :f, players: 16, coaches: 1, slots: [[1, 20], [3, 20]], kickoff: 18,
    teams: [['SF1', 'Nationale 3 Féminine']] },
  { name: 'Moins de 18 ans', gender: :m, players: 14, coaches: 1, slots: [[2, 18]], kickoff: 15,
    teams: [['-18M', 'Championnat Régional -18']] }
].freeze

name_pools = { m: MEN.product(LAST_NAMES).shuffle(random: rng), f: WOMEN.product(LAST_NAMES).shuffle(random: rng) }
new_user = lambda do |gender|
  first, last = name_pools[gender].pop
  User.create!(first_name: first, last_name: last, password: 'password',
               email: I18n.transliterate("#{first}.#{last}@example.com").downcase,
               phone_number: format('06%08d', rng.rand(10**8)))
end

admin = User.create!(first_name: 'Admin', last_name: 'Local', email: 'admin@example.com', password: 'password',
                     super_admin: true)
club = Club.create!(name: 'HBC Martigua')
club.add_admin!(admin)
home = Location.create!(name: 'Gymnase Jean Jaurès', address: '12 rue Jean Jaurès, 75019 Paris')
opponents = OPPONENTS.map do |name|
  [Club.create!(name:), Location.create!(name: "Gymnase #{name}", address: "1 place de la Mairie, #{name}")]
end

# One match day per weekend, from 6 weeks ago to 5 weeks ahead
calendar = Calendar.create!(season: Season.current, name: 'Calendrier FFHB')
days = (-6..5).index_with do |week|
  saturday = (monday + week.weeks + 5.days).to_date
  calendar.days.create!(name: "Journée #{week + 7}", period_start_date: saturday, period_end_date: saturday + 1)
end

injured = []
SECTIONS.each do |cfg|
  section = club.sections.create!(name: cfg[:name])
  section.add_coach!(admin)
  cfg[:coaches].times { section.add_coach!(new_user.call(cfg[:gender])) }

  players = Array.new(cfg[:players]) { new_user.call(cfg[:gender]) }
  players.each_with_index do |player, i|
    section.add_player!(player)
    section.participations.find_by!(user: player, role: Participation::PLAYER)
           .update!(main_position: Participation::POSITIONS[i % Participation::POSITIONS.size])
  end
  keepers = section.groups.create!(name: 'GARDIENS', description: 'Gardiens de but', color: '#1d4ed8',
                                   season: Season.current)
  players.each_slice(Participation::POSITIONS.size).map(&:first).each { keepers.add_user!(it) }
  injured << players.last

  # Trainings from 4 weeks ago to 3 weeks ahead; past ones mostly answered and validated by the coach
  (-4..3).each do |week|
    cfg[:slots].each do |wday, hour|
      start = monday + week.weeks + wday.days + hour.hours
      cancelled = week == 1 && wday == cfg[:slots].first.first
      training = Training.create!(start_datetime: start, end_datetime: start + 2.hours, location: home,
                                  sections: [section], groups: [section.group_every_players],
                                  max_capacity: 30, cancelled:,
                                  cancel_reason: ('Gymnase fermé (vacances scolaires)' if cancelled))
      next if cancelled

      players.each do |player|
        next if rng.rand > (start.past? ? 0.85 : 0.5)

        present = rng.rand < 0.75
        training.training_presences.create!(user: player, is_present: present,
                                            presence_validated: (present && rng.rand < 0.9 if start.past?))
      end
    end
  end

  cfg[:teams].each_with_index do |(team_name, championship_name), t|
    team = Team.create!(club:, name: "Martigua #{team_name}", sections: [section])
    championship = Championship.create!(name: championship_name, calendar:)
    championship.enroll_team!(team)
    rivals = opponents.map { |opp_club, gym| [Team.create!(club: opp_club, name: "#{opp_club.name} #{team_name}"), gym] }
    rivals.each { championship.enroll_team!(it.first) }
    squad = players.each_slice(14).to_a[t] # SM1 and SM2 play the same day: disjoint squads

    days.each do |week, day|
      rival, gym = rivals[week % rivals.size]
      home_game = week.even?
      start = day.period_start_date.in_time_zone + (cfg[:kickoff] - (2 * t)).hours
      match = Match.create!(championship:, day:, start_datetime: start, end_datetime: start + 2.hours,
                            local_team: home_game ? team : rival, visitor_team: home_game ? rival : team,
                            location: home_game ? home : gym,
                            meeting_datetime: start - (home_game ? 1 : 2).hours,
                            meeting_location: home_game ? home.name : 'Parking du gymnase',
                            local_score: (rng.rand(18..34) if start.past?),
                            visitor_score: (rng.rand(18..34) if start.past?))
      next if start > 3.weeks.from_now

      players.each do |player|
        next if rng.rand > (start.past? ? 0.9 : 0.6)

        match.match_availabilities.create!(user: player, available: rng.rand < 0.8)
      end
      squad.first(12).each { match.selections.create!(user: it, team:) } if start < 1.week.from_now
    end
  end
end

# Created last so its callbacks update the presences and availabilities above
injured.each do |player|
  Absence.create!(user: player, name: 'Blessure', start_at: monday.to_date, end_at: (monday + 3.weeks).to_date,
                  comment: 'Entorse cheville')
end

$stdout.puts "Mock data: #{User.count} users, #{Section.count} sections, #{Match.count} matches, " \
             "#{Training.count} trainings. Login: admin@example.com / password"

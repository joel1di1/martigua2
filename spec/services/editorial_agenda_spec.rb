# frozen_string_literal: true

require 'rails_helper'

RSpec.describe EditorialAgenda do
  describe '.saturday_for' do
    {
      Date.new(2027, 1, 11) => Date.new(2027, 1, 16), # Monday
      Date.new(2027, 1, 15) => Date.new(2027, 1, 16), # Friday
      Date.new(2027, 1, 16) => Date.new(2027, 1, 16), # Saturday
      Date.new(2027, 1, 17) => Date.new(2027, 1, 16) # Sunday
    }.each do |date, saturday|
      it "picks #{saturday} on #{date.strftime('%A')}" do
        expect(EditorialAgenda.saturday_for(date)).to eq(saturday)
      end
    end
  end

  describe '.weekend_items' do
    let(:martigua) { create(:club, name: 'Martigua SCL') }
    let(:other_club) { create(:club, name: 'Vertou HB') }
    let(:martigua_team) { create(:team, name: 'Martigua 1H', club: martigua) }
    let(:other_team) { create(:team, name: 'VHB 2', club: other_club) }
    let(:opponent) { create(:team, name: 'Pantin HC') }
    let(:saturday) { Date.new(2027, 1, 16) }
    let(:day) { create(:day, period_start_date: saturday, period_end_date: saturday + 1) }

    def create_match(start_datetime, local_team: martigua_team, match_day: day)
      create(:match, day: match_day, local_team:, visitor_team: opponent, start_datetime:)
    end

    def weekend_items
      EditorialAgenda.weekend_items(club: martigua)
    end

    around { |example| Timecop.freeze(Time.zone.local(2027, 1, 13, 10)) { example.run } } # Wednesday

    before do
      create(:section, club: martigua).teams << martigua_team
      create(:section, club: other_club).teams << other_team
    end

    it 'returns only the club matches of the upcoming weekend, without limit' do
      9.times { |i| create_match(Time.zone.local(2027, 1, 16, 10 + i)) }
      create_match(Time.zone.local(2027, 1, 16, 14), local_team: other_team)
      create_match(Time.zone.local(2027, 1, 23, 14))

      chosen_saturday, items = weekend_items

      expect(chosen_saturday).to eq(saturday)
      expect(items.size).to eq(9)
      expect(items.map(&:title).uniq).to eq(['Martigua 1H vs Pantin HC'])
    end

    it 'mixes weekend matches with upcoming events sorted by date, matches without time closing their weekend' do
      create_match(nil)
      create_match(Time.zone.local(2027, 1, 17, 11))
      create_match(Time.zone.local(2027, 1, 16, 18))
      create(:club_event, title: 'Soirée', starts_at: Time.zone.local(2027, 1, 16, 20))
      create(:club_event, title: 'Plus tard', starts_at: Time.zone.local(2027, 2, 6, 20))
      create(:club_event, title: 'Passé', starts_at: Time.zone.local(2027, 1, 10, 20))

      _, items = weekend_items

      expect(items.map { |item| [item.kind, item.starts_at] }).to eq(
        [[:match, Time.zone.local(2027, 1, 16, 18)], [:event, Time.zone.local(2027, 1, 16, 20)],
         [:match, Time.zone.local(2027, 1, 17, 11)], [:match, nil], [:event, Time.zone.local(2027, 2, 6, 20)]]
      )
    end

    it 'limits upcoming events to 8' do
      9.times { |i| create(:club_event, starts_at: Time.zone.local(2027, 2, 1 + i, 20)) }

      _, items = weekend_items

      expect(items.size).to eq(8)
    end

    it 'skips to the next weekend with matches when the weekend has none' do
      later_day = create(:day, period_start_date: Date.new(2027, 1, 30), period_end_date: Date.new(2027, 1, 31))
      create_match(Time.zone.local(2027, 1, 20, 20), match_day: later_day) # weekday match, ignored
      create_match(Time.zone.local(2027, 1, 31, 15), match_day: later_day)

      chosen_saturday, items = weekend_items

      expect(chosen_saturday).to eq(Date.new(2027, 1, 30))
      expect(items.map(&:starts_at)).to eq([Time.zone.local(2027, 1, 31, 15)])
    end

    it 'skips a weekend without matches even if it has club events' do
      create(:club_event, title: 'AG', starts_at: Time.zone.local(2027, 1, 17, 10))
      create_match(Time.zone.local(2027, 1, 23, 14))

      chosen_saturday, items = weekend_items

      expect(chosen_saturday).to eq(Date.new(2027, 1, 23))
      expect(items.map(&:kind)).to eq(%i[event match])
    end

    it 'keeps the current weekend, empty, when no future match exists' do
      expect(weekend_items).to eq([saturday, []])
    end
  end
end

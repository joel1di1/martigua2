# frozen_string_literal: true

require 'rails_helper'

RSpec.describe EditorialAgenda do
  describe '.upcoming_matches' do
    let(:martigua) { create(:club, name: 'Martigua SLC') }
    let(:other_club) { create(:club, name: 'Vertou HB') }
    let(:martigua_section) { create(:section, club: martigua) }
    let(:other_section) { create(:section, club: other_club) }
    let(:martigua_team) { create(:team, name: 'Martigua 1H', club: martigua) }
    let(:other_team) { create(:team, name: 'VHB 2', club: other_club) }
    let(:opponent) { create(:team, name: 'Pantin HC') }
    let(:championship) { create(:championship, name: 'Régional') }
    let(:day) { create(:day, period_start_date: 2.days.from_now.to_date, period_end_date: 3.days.from_now.to_date) }

    before do
      martigua_section.teams << martigua_team
      other_section.teams << other_team
      create(:match, championship:, day:, local_team: martigua_team, visitor_team: opponent, start_datetime: 2.days.from_now)
      create(:match, championship:, day:, local_team: other_team, visitor_team: opponent, start_datetime: 2.days.from_now)
    end

    it 'returns only matches belonging to the target club' do
      matches = EditorialAgenda.upcoming_matches(club: martigua)

      expect(matches.map { |m| m.local_team.name }).to eq(['Martigua 1H'])
    end
  end
end

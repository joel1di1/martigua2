# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Visitors' do
  describe 'GET /' do
    context 'when not signed in' do
      before { get '/' }

      it { expect(response).to have_http_status(:ok) }
      it { expect(response).to render_template('index') }
      it { expect(response.body).to include('MARTIGUA') }
      it { expect(response.body).to include('Connexion') }
    end

    context 'when signed in as a user with a section' do
      let(:user) { create(:one_section_player) }

      before do
        sign_in user, scope: :user
        get '/'
      end

      it { expect(response).to have_http_status(:ok) }
      it { expect(response.body).to include('Mon espace') }
      it { expect(response.body).to include(section_path(user.sections.first)) }
    end

    context 'when upcoming club matches exist' do
      let(:section) { create(:section) }
      let(:club_team) { create(:team, name: 'Martigua Seniors A', club: section.club) }
      let(:opponent_team) { create(:team, name: 'Pantin HC') }
      let(:championship) { create(:championship, name: 'Régional') }
      let(:day) { create(:day, period_start_date: 2.days.from_now.to_date, period_end_date: 3.days.from_now.to_date) }

      before do
        section.teams << club_team
        create(:match, championship:, day:, local_team: club_team, visitor_team: opponent_team,
                       start_datetime: 2.days.from_now)
        get '/'
      end

      it 'displays the upcoming club match in the agenda' do
        expect(response.body).to include('Martigua Seniors A vs Pantin HC')
      end
    end
  end
end

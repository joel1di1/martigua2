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

      it 'displays the updated 2026-2027 membership fees' do
        expect(response.body).to include('189 €', '257 €', '270 €', 'À partir de')
        expect(response.body).not_to include('188,50 €')
        expect(response.body).to include('Baby hand, U9, U11, U13', 'U15, U18', '/ saison – Senior')
        expect(response.body).to include('1 ou 2 entraînements / semaine', 'Championnat 75/92')
        expect(response.body).to include('Hors frais de mutation éventuels')
        expect(response.body).not_to include('Maillot offert', 'Maillot fourni', 'Équipement complet')
      end

      it 'displays the president initials VT on club yellow instead of a photo' do
        expect(response.body).not_to include('vincent-travailleur')
        expect(response.body).to include('background-color: var(--color-martigua)')
        expect(response.body).to include('>VT<')
      end

      it 'displays the club hero presentation with line breaks' do
        expect(response.body).to include(
          "Dans le 19ème. En Jaune et Noir.<br />\n" \
          "Des femmes, des hommes, des valeurs.<br />\n" \
          "De Jaurès à Hautpoul.<br />\n" \
          "Populaire, inclusif et solidaire.<br />\n" \
          'Depuis 1978.'
        )
      end

      it 'displays the club partners with grayscale hover effect' do
        expect(response.body).to include('TDTF', 'Leetchi', 'Outsiders Handball', 'Paname Brewing Co', 'FFHandball',
                                         'Comité de Paris de Handball (75)', 'Alliance 3', 'Mairie du 19e')
        expect(response.body).to include('grayscale opacity-75 group-hover:grayscale-0')
        expect(response.body).not_to include('L&#39;Alliance', 'Le Comptoir du Canal', 'Atelier 19', 'Crimée Santé')
      end

      it 'displays the four senior teams in order' do
        expect(response.body).to match(/Seniors M1.*Seniors M2.*Seniors F1.*Seniors F2/m)
      end

      it 'labels the U15 team as Garçons' do
        expect(response.body).to match(%r{Catégorie U15(?:(?!</article>).)*Garçons}m)
      end

      it 'renders the Instagram button with gradient styling and icon' do
        expect(response.body).to include('href="https://www.instagram.com/martiguahandball/"')
        expect(response.body).to include('bg-linear-to-tr')
        expect(response.body).to include('text-white')
        expect(response.body).to include('<svg')
      end

      it 'uses the medal icon on dark background for Seniors M2 instead of a photo' do
        expect(response.body).not_to include('seniors-m')
        expect(response.body).to match(%r{bg-martigua-dark[^>]*>🏅</div>(?:(?!</article>).)*Seniors M2}m)
      end

      it 'displays the club phone number as a clickable tel link' do
        expect(response.body).to include('href="tel:0615222025"')
        expect(response.body).to include('06 15 22 20 25')
      end

      it 'uses the handball icon on dark background for U18 and U15 instead of photos' do
        expect(response.body).not_to include('editorial/equipes/u18', 'editorial/equipes/u15')
        expect(response.body).to match(%r{bg-martigua-dark[^>]*>🤾</div>(?:(?!</article>).)*Catégories U18}m)
        expect(response.body).to match(%r{bg-martigua-dark[^>]*>🤾</div>(?:(?!</article>).)*Catégorie U15}m)
      end

      it 'includes SCL in the club name across title, navbar, footer and teams intro' do
        expect(response.body).to include('<title>Martigua SCL Handball – Paris 19e</title>')
        expect(response.body).to include('Martigua SCL<br />Handball')
        expect(response.body).to include('Martigua SCL Handball</h2>')
        expect(response.body).to include('le Martigua SCL accueille tout le monde')
      end

      it 'displays the updated club address in Contact' do
        expect(response.body).to include('27 rue Riquet, 75019 Paris')
        expect(response.body).not_to include('27 Rue de Crimée')
      end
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
      let(:day) { create(:day, period_start_date: Date.new(2027, 1, 16), period_end_date: Date.new(2027, 1, 17)) }

      around { |example| Timecop.freeze(Time.zone.local(2027, 1, 13, 10)) { example.run } }

      before do
        section.teams << club_team
        create(:match, championship:, day:, local_team: club_team, visitor_team: opponent_team,
                       start_datetime: Time.zone.local(2027, 1, 16, 14))
        create(:match, championship:, day:, local_team: club_team, visitor_team: opponent_team, start_datetime: nil)
        get '/'
      end

      it 'displays the weekend club matches in the agenda' do
        expect(response.body).to include('Les matchs du week-end du 16-17 janvier')
        expect(response.body).to include('Martigua Seniors A vs Pantin HC')
        expect(response.body).to include('Samedi 14h00')
        expect(response.body).to include('Week-end · Horaire à venir')
      end
    end
  end
end

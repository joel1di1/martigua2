# frozen_string_literal: true

describe 'Manage selections', :devise, :js do
  let(:section) { create(:section) }
  let(:coach) { create(:user, with_section_as_coach: section) }
  let!(:player_one) { create(:user, with_section: section, first_name: 'Alice', last_name: 'Alpha') }
  let!(:player_two) { create(:user, with_section: section, first_name: 'Bob', last_name: 'Beta') }
  let(:championship) { create(:championship) }
  let(:team) { create(:team, with_section: section, enrolled_in: championship, name: 'SM1') }
  let(:match) { create(:match, championship:, local_team: team) }
  let(:day) { match.day }

  before do
    signin coach.email, coach.password, close_notice: true
  end

  it 'keeps left panels open when selecting and unselecting players via Turbo Streams' do
    visit section_day_selections_path(section, day)

    click_button '2 sans réponses'
    expect(page).to have_css('#no_response_players', visible: :visible)

    within("#no_response_players li[data-player-id='#{player_one.id}']") do
      click_button team.name
    end

    expect(page).to have_css("#selection-match-#{match.id}-team-#{team.id}", text: player_one.short_name)
    expect(page).to have_css("#selection-match-#{match.id}-team-#{team.id}-count", text: '(1)')
    expect(page).to have_css('#no_response_players', visible: :visible, text: player_two.short_name)
    expect(page).to have_css('#no_response_players_count', text: '1 sans réponses')

    within("#selection-match-#{match.id}-team-#{team.id} li[data-player-id='#{player_one.id}']") do
      find("form[action*='/selections/'] button[type='submit']").click
    end

    expect(page).to have_no_css("#selection-match-#{match.id}-team-#{team.id}", text: player_one.short_name)
    expect(page).to have_css("#selection-match-#{match.id}-team-#{team.id}-count", text: '(0)')
    expect(page).to have_css('#no_response_players', visible: :visible, text: player_one.short_name)
    expect(page).to have_css('#no_response_players_count', text: '2 sans réponses')
  end
end

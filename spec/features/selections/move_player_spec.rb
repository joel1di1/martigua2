# frozen_string_literal: true

# Feature: Build a team selection
#   As a coach
#   I want a player to move into a team, and back, as soon as I click
#   So building the selections of a day stays fluid
describe 'Move a player in and out of a team selection', :devise, :js do
  let(:section) { create(:section) }
  let(:coach) { create(:user, with_section_as_coach: section) }
  let(:championship) { create(:championship) }
  let(:team) { create(:team, with_section: section, enrolled_in: championship) }
  let(:match) { create(:match, championship:, local_team: team) }
  let(:player) { create(:user, first_name: 'Alice', last_name: 'Ailiere', with_section: section) }
  let(:team_column) { "#selection-team-#{match.id}-#{team.id}" }

  before { create(:match_availability, match:, user: player, available: true) }

  it 'moves the row, updates the counters and the mail summary' do
    signin_user coach
    visit section_day_selections_path(section, match.day)
    click_on '1 dispos'

    within('#available_players') { click_on team.name }

    within(team_column) do
      expect(page).to have_text('Alice Ailiere')
      expect(page).to have_css('[data-selection-counter]', text: '1')
    end
    expect(page).to have_no_css('#available_players li[data-player-id]')
    # Only the server's Turbo Stream answer rewrites the (hidden) mail summary
    expect(page).to have_css('#selection-mail', text: 'Composition (1)', visible: :all)

    selection = Selection.find_by!(match:, user: player)
    within(team_column) { find("form[action$='/selections/#{selection.id}'] button").click }

    within(team_column) { expect(page).to have_no_text('Alice Ailiere') }
    expect(page).to have_css('#available_players li[data-player-id]', text: 'Alice Ailiere')
    expect(page).to have_css('#selection-mail', text: 'Composition (0)', visible: :all)
    expect(Selection.exists?(selection.id)).to be(false)
  end

  it 'keeps the lists the coach opened' do
    create(:user, first_name: 'Bruno', last_name: 'Muet', with_section: section)
    signin_user coach
    visit section_day_selections_path(section, match.day)

    click_on '1 dispos'
    click_on '1 sans réponses'
    expect(page).to have_css('#no_response_players', text: 'Bruno Muet')

    within('#available_players') { click_on team.name }

    expect(page).to have_css('#selection-mail', text: 'Composition (1)', visible: :all)
    expect(page).to have_css('#no_response_players', text: 'Bruno Muet')
  end
end

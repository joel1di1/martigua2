# frozen_string_literal: true

# Feature: Answer a training without losing my place
#   As a player
#   I want to answer a training far down the list
#   So the page updates in place instead of jumping back to the top
#   (turbo-refresh-method morph + turbo-refresh-scroll preserve, layouts/_headers)
describe 'Answer a training presence keeps the scroll position', :devise, :js do
  let(:section) { create(:section) }
  let!(:trainings) do
    Array.new(10) do |i|
      create(:training, sections: [section], groups: [section.group_every_players], max_capacity: nil,
                        start_datetime: (i + 1).days.from_now.change(hour: 20))
    end
  end
  let(:player) { create(:user, with_section: section) }

  it 'morphs the answered training in place' do
    signin_user player
    page.current_window.resize_to(1280, 500)
    visit section_trainings_path(section)

    last_training = -> { find('ul[role="list"] > li', text: I18n.l(trainings.last.start_datetime, format: '%a %d %b %R')) }
    page.scroll_to(last_training.call, align: :center)
    scroll_before = page.evaluate_script('window.scrollY')
    expect(scroll_before).to be_positive

    within(last_training.call) { click_on 'Présent' }

    within(last_training.call) { expect(page).to have_button("m'indiquer absent") }
    # the answered card gets shorter, so the browser may clamp the scroll by a few pixels
    expect(page.evaluate_script('window.scrollY')).to be_within(20).of(scroll_before)
    expect(player.present_for?(trainings.last)).to be(true)
  end
end

# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Editorial feature flag' do
  around do |example|
    prev_public = ENV.fetch('EDITORIAL_SITE_PUBLIC', nil)
    prev_token = ENV.fetch('EDITORIAL_PREVIEW_TOKEN', nil)
    ENV['EDITORIAL_SITE_PUBLIC'] = 'false'
    ENV['EDITORIAL_PREVIEW_TOKEN'] = 'secret-preview-123'
    example.run
  ensure
    ENV['EDITORIAL_SITE_PUBLIC'] = prev_public
    ENV['EDITORIAL_PREVIEW_TOKEN'] = prev_token
  end

  it 'serves the legacy login page to anonymous visitors when flag is off' do
    get '/'

    expect(response).to have_http_status(:ok)
    expect(response.body).to include('Le site des joueuses et joueurs du Martigua')
  end

  it 'redirects regular signed-in users to their section when flag is off' do
    user = create(:one_section_player)
    sign_in user, scope: :user

    get '/'

    expect(response).to redirect_to(section_path(user.sections.first))
  end

  it 'shows the editorial homepage to editorial managers when flag is off' do
    club = create(:club)
    com_user = create(:user)
    ClubAdminRole.create!(club:, user: com_user, name: ClubAdminRole::COMMUNICATION)
    sign_in com_user, scope: :user

    get '/'

    expect(response).to have_http_status(:ok)
    expect(response.body).to include('MARTIGUA')
  end

  it 'unlocks preview for anonymous visitors with valid token and clears with off' do
    get '/', params: { editorial_preview: 'secret-preview-123' }
    expect(response.body).to include('MARTIGUA')

    get '/'
    expect(response.body).to include('MARTIGUA')

    get '/', params: { editorial_preview: 'off' }
    expect(response.body).to include('Le site des joueuses et joueurs du Martigua')
  end
end

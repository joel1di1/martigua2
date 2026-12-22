# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Signed-in logo' do
  it 'uses the public site logo' do
    user = create(:one_section_player)
    sign_in user, scope: :user

    get section_path(user.sections.first)

    expect(response.body).to match(%r{<img[^>]+alt="Logo Martigua"[^>]+/assets/editorial/logo-})
    expect(response.body).not_to include('wixstatic')
  end
end

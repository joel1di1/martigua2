# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Editorial::Roles' do
  let!(:club) { create(:club, name: 'Martigua SLC') }
  let(:super_admin) { create(:user, super_admin: true) }
  let(:com_user) do
    create(:user).tap { |u| ClubAdminRole.create!(club:, user: u, name: ClubAdminRole::COMMUNICATION) }
  end
  let(:target_user) { create(:user, first_name: 'Julien', last_name: 'Test') }

  it 'forbids non-super-admins from managing communication roles' do
    sign_in com_user, scope: :user
    get editorial_roles_path

    expect(response).to redirect_to(editorial_news_articles_path)
  end

  it 'lists only current-season members in alphabetical order with autocomplete' do
    section = create(:section, club:)
    zoe = create(:user, first_name: 'Zoé', last_name: 'Martin', email: 'zoe@example.com')
    alice = create(:user, first_name: 'Alice', last_name: 'Dupont', email: 'alice@example.com')
    inactive = create(:user, first_name: 'Ancien', last_name: 'Joueur', email: 'ancien@example.com')
    section.add_player!(zoe)
    section.add_player!(alice)

    sign_in super_admin, scope: :user
    get editorial_roles_path

    expect(response).to have_http_status(:ok)
    expect(response.body).to include('data-controller="ts--select"')
    expect(response.body).not_to include(inactive.email)
    expect(response.body.index(alice.email)).to be < response.body.index(zoe.email)
  end

  it 'allows super_admin to grant and revoke communication role' do
    sign_in super_admin, scope: :user

    expect do
      post editorial_roles_path, params: { user_id: target_user.id }
    end.to change(ClubAdminRole.where(name: ClubAdminRole::COMMUNICATION), :count).by(1)

    expect(target_user.reload).to be_editorial_manager
    expect(target_user).not_to be_admin_of(club)

    role = ClubAdminRole.find_by!(user: target_user, name: ClubAdminRole::COMMUNICATION)
    expect { delete editorial_role_path(role) }.to change(ClubAdminRole, :count).by(-1)
    expect(target_user.reload).not_to be_editorial_manager
  end
end

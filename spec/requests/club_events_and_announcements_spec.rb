# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'ClubEvents & ClubAnnouncements' do
  let(:club) { create(:club) }
  let(:member) { create(:one_section_player) }
  let(:com_user) do
    create(:user).tap { |u| ClubAdminRole.create!(club:, user: u, name: ClubAdminRole::COMMUNICATION) }
  end

  describe 'ClubEvents' do
    it 'displays the weekend club events in the public homepage agenda' do
      Timecop.freeze(Time.zone.local(2027, 1, 13, 10)) do
        create(:club_event, title: 'Forum des assos 19e', category: 'Forum des assos',
                            starts_at: Time.zone.local(2027, 1, 16, 14))

        get '/'
      end

      expect(response).to have_http_status(:ok)
      expect(response.body).to include('Forum des assos 19e')
    end

    it 'allows communication role to create, update and delete events' do
      sign_in com_user, scope: :user

      expect do
        post editorial_club_events_path, params: {
          club_event: { title: 'Journée du club', category: 'Journée du club', starts_at: 10.days.from_now }
        }
      end.to change(ClubEvent, :count).by(1)

      event = ClubEvent.find_by!(title: 'Journée du club')
      patch editorial_club_event_path(event), params: { club_event: { title: 'Grande journée du club' } }
      expect(event.reload.title).to eq('Grande journée du club')

      expect { delete editorial_club_event_path(event) }.to change(ClubEvent, :count).by(-1)
    end
  end

  describe 'ClubAnnouncements' do
    it 'shows the unseen announcement banner to signed-in members and hides it after dismiss' do
      create(:club_announcement, title: 'AG annuelle vendredi', body: 'Rendez-vous à 19h au gymnase.')
      sign_in member, scope: :user

      get section_path(member.sections.first)
      expect(response.body).to include('AG annuelle vendredi')

      post dismiss_club_announcements_path
      expect(response).to redirect_to(club_announcements_path)

      get section_path(member.sections.first)
      expect(response.body).not_to include('AG annuelle vendredi')
    end

    it 'allows communication role to publish announcements' do
      sign_in com_user, scope: :user

      expect do
        post editorial_club_announcements_path, params: {
          club_announcement: { title: 'Reprise des entraînements', body: 'Dès mardi 19h.' }
        }
      end.to change(ClubAnnouncement, :count).by(1)
    end
  end
end

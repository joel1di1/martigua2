# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Editorial::ContactMessages' do
  let(:club) { create(:club) }
  let(:com_user) do
    create(:user, first_name: 'Julien', last_name: 'Admin').tap do |u|
      ClubAdminRole.create!(club:, user: u, name: ClubAdminRole::COMMUNICATION)
    end
  end
  let(:regular_user) { create(:user) }

  before do
    ContactMessage.create!(
      first_name: 'Jean', last_name: 'Dupont', email: 'jean@example.com',
      subject: 'Inscription au club', body: 'Bonjour, comment venir essayer ?'
    )
    ContactMessage.create!(
      first_name: 'Marie', last_name: 'Curie', email: 'marie@example.com',
      subject: 'Partenariat', body: 'On souhaite sponsoriser le club.',
      handled_at: 1.hour.ago, handled_by: com_user
    )
  end

  it 'forbids regular users' do
    sign_in regular_user, scope: :user
    get editorial_contact_messages_path

    expect(response).to redirect_to(root_path)
  end

  it 'filters messages by status and subject and exports CSV' do
    sign_in com_user, scope: :user

    get editorial_contact_messages_path(status: 'unhandled')
    expect(response).to have_http_status(:ok)
    expect(response.body).to include('Jean Dupont')
    expect(response.body).not_to include('Marie Curie')

    get editorial_contact_messages_path(subject: 'Partenariat')
    expect(response.body).to include('Marie Curie')
    expect(response.body).not_to include('Jean Dupont')

    get editorial_contact_messages_path(format: :csv)
    expect(response.media_type).to eq('text/csv')
    expect(response.body).to include('jean@example.com', 'marie@example.com')
  end

  it 'marks messages as handled and deletes them' do
    sign_in com_user, scope: :user

    msg = ContactMessage.find_by!(email: 'jean@example.com')
    patch mark_handled_editorial_contact_message_path(msg)
    expect(msg.reload).to be_handled
    expect(msg.handled_by).to eq(com_user)

    expect { delete editorial_contact_message_path(msg) }.to change(ContactMessage, :count).by(-1)
  end
end

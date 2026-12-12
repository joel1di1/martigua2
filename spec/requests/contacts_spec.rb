# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Contacts' do
  include ActiveJob::TestHelper

  describe 'POST /contact' do
    let(:valid_params) do
      {
        contact: {
          first_name: 'Jean',
          last_name: 'Dupont',
          email: 'jean@example.com',
          subject: 'Inscription au club',
          message: 'Bonjour, comment venir faire un essai ?'
        }
      }
    end

    it 'persists the contact message, enqueues a contact email, and redirects with notice' do
      expect do
        post contact_path, params: valid_params
      end.to change(ContactMessage, :count).by(1)
         .and have_enqueued_mail(ContactMailer, :contact_email)

      expect(response).to redirect_to(root_path(anchor: 'contact'))
      expect(flash[:notice]).to be_present
    end

    it 'silently ignores spam filling the honeypot field' do
      expect do
        post contact_path, params: valid_params.deep_merge(contact: { website: 'https://spam.example' })
      end.not_to have_enqueued_mail(ContactMailer, :contact_email)

      expect(response).to redirect_to(root_path(anchor: 'contact'))
    end

    it 'rejects submission without email or message' do
      expect do
        post contact_path, params: { contact: { first_name: 'Jean', email: '', message: '' } }
      end.not_to have_enqueued_mail(ContactMailer, :contact_email)

      expect(response).to redirect_to(root_path(anchor: 'contact'))
      expect(flash[:alert]).to be_present
    end
  end
end

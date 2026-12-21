# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Contacts' do
  include ActiveJob::TestHelper

  describe 'POST /contact' do
    let(:token) { Timecop.travel(1.minute.ago) { ContactMessage.form_token } }
    let(:valid_params) do
      {
        contact: {
          first_name: 'Jean',
          last_name: 'Dupont',
          email: 'jean@example.com',
          subject: 'Inscription au club',
          message: 'Bonjour, comment venir faire un essai ?',
          token:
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
        post contact_path, params: { contact: { first_name: 'Jean', email: '', message: '', token: } }
      end.not_to have_enqueued_mail(ContactMailer, :contact_email)

      expect(response).to redirect_to(root_path(anchor: 'contact'))
      expect(flash[:alert]).to be_present
    end

    it 'rejects an invalid email' do
      expect do
        post contact_path, params: valid_params.deep_merge(contact: { email: 'not-an-email' })
      end.not_to change(ContactMessage, :count)

      expect(flash[:alert]).to be_present
    end

    it 'rejects a too long message' do
      expect do
        post contact_path, params: valid_params.deep_merge(contact: { message: 'a' * 5001 })
      end.not_to change(ContactMessage, :count)
    end

    {
      'missing' => nil,
      'forged' => 'forged--token',
      'submitted too fast' => -> { ContactMessage.form_token },
      'expired' => -> { Timecop.travel(73.hours.ago) { ContactMessage.form_token } }
    }.each do |label, bad_token|
      it "silently ignores a #{label} token" do
        bad = bad_token.respond_to?(:call) ? bad_token.call : bad_token

        expect do
          post contact_path, params: valid_params.deep_merge(contact: { token: bad })
        end.not_to change(ContactMessage, :count)

        expect(enqueued_jobs).to be_empty
        expect(flash[:notice]).to be_present
      end
    end

    it 'accepts a token only once and asks to reload the page' do
      post contact_path, params: valid_params

      expect do
        post contact_path, params: valid_params
      end.not_to change(ContactMessage, :count)

      expect(flash[:alert]).to include('Rechargez la page')
    end
  end
end

# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Documents' do
  let(:club) { create(:club) }
  let(:member) { create(:one_section_player, password: 'password123') }
  let(:com_user) do
    create(:user).tap { |u| ClubAdminRole.create!(club:, user: u, name: ClubAdminRole::COMMUNICATION) }
  end
  let(:sample_file) do
    Rack::Test::UploadedFile.new(
      StringIO.new('%PDF-1.4 test content'),
      'application/pdf',
      original_filename: 'reglement-2026.pdf'
    )
  end

  describe 'shareable URLs (/documents/:id)' do
    let!(:doc) do
      ClubDocument.create!(title: 'Règlement intérieur', file: sample_file)
    end

    it 'redirects unauthenticated visitors to sign_in and returns them to the document after login' do
      get document_path(doc)
      expect(response).to redirect_to(new_user_session_path)

      post user_session_path, params: { user: { email: member.email, password: 'password123' } }
      expect(response).to redirect_to(document_url(doc))

      follow_redirect!
      expect(response).to have_http_status(:found)
      expect(response.location).to include('/rails/active_storage/blobs/')
    end
  end

  describe 'folder privacy' do
    let!(:public_folder) { DocumentFolder.create!(name: 'Administratif', private: false) }
    let!(:private_folder) { DocumentFolder.create!(name: 'Bureau privé', private: true) }
    let!(:private_doc) { ClubDocument.create!(title: 'Budget 2026', document_folder: private_folder, file: sample_file) }

    it 'hides private folders and blocks access to private documents for regular members' do
      sign_in member, scope: :user

      get documents_path
      expect(response.body).to include(public_folder.name)
      expect(response.body).not_to include(private_folder.name)

      get document_path(private_doc)
      expect(response).to redirect_to(documents_path)
      expect(flash[:alert]).to be_present
    end

    it 'allows communication role to view private folders and open private documents' do
      sign_in com_user, scope: :user

      get documents_path
      expect(response.body).to include(private_folder.name)

      get document_path(private_doc)
      expect(response).to have_http_status(:found)
      expect(response.location).to include('/rails/active_storage/blobs/')
    end
  end

  describe 'document visibility' do
    let!(:members_doc) { ClubDocument.create!(title: 'Charte adhérents', file: upload_pdf) }
    let!(:admins_doc) { ClubDocument.create!(title: 'CR Bureau', private: true, file: upload_pdf) }

    def upload_pdf
      Rack::Test::UploadedFile.new(
        StringIO.new('%PDF-1.4 test content'),
        'application/pdf',
        original_filename: 'doc.pdf'
      )
    end

    it 'defaults new documents to visible by members' do
      expect(members_doc.private?).to be(false)
    end

    it 'hides admin-only documents from regular members in list, search and direct link' do
      sign_in member, scope: :user

      get documents_path
      expect(response.body).to include('Charte adhérents')
      expect(response.body).not_to include('CR Bureau')

      get documents_path(q: 'Bureau')
      expect(response.body).not_to include('CR Bureau')

      get document_path(admins_doc)
      expect(response).to redirect_to(documents_path)
      expect(flash[:alert]).to be_present
    end

    it 'shows all documents with visibility badges to admins and lets them create/update visibility' do
      sign_in com_user, scope: :user

      get documents_path
      expect(response.body).to include('Charte adhérents', 'CR Bureau', 'Admins uniquement', 'Adhérents')

      get document_path(admins_doc)
      expect(response).to have_http_status(:found)
      expect(response.location).to include('/rails/active_storage/blobs/')

      post documents_path, params: { club_document: { title: 'Budget prévisionnel', private: true, file: upload_pdf } }
      created = ClubDocument.find_by!(title: 'Budget prévisionnel')
      expect(created.private?).to be(true)

      patch document_path(created), params: { club_document: { private: false } }
      expect(created.reload.private?).to be(false)
    end
  end

  describe 'admin management' do
    it 'allows communication role to create folders, upload and delete documents' do
      sign_in com_user, scope: :user

      expect do
        post document_folders_path, params: { document_folder: { name: 'Statuts', private: false } }
      end.to change(DocumentFolder, :count).by(1)

      folder = DocumentFolder.find_by!(name: 'Statuts')
      expect do
        post documents_path, params: { club_document: { document_folder_id: folder.id, file: sample_file } }
      end.to change(ClubDocument, :count).by(1)

      doc = ClubDocument.last
      expect(doc.title).to eq('reglement-2026')

      expect { delete document_path(doc) }.to change(ClubDocument, :count).by(-1)
    end
  end
end

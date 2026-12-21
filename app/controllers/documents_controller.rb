# frozen_string_literal: true

class DocumentsController < ApplicationController
  offers_new_design

  before_action :require_editorial_manager!, only: %i[create update destroy]

  def index
    @folders = DocumentFolder.visible_to(current_user).ordered
    @current_folder = find_current_folder
    @query = params[:q].to_s.strip
    @documents = load_documents
  end

  def show
    document = ClubDocument.find(params.expect(:id))
    return redirect_to documents_path, alert: "Vous n'avez pas accès à ce document." unless document.accessible_by?(current_user)

    disposition = params[:download].present? ? :attachment : :inline
    redirect_to rails_blob_path(document.file, disposition:), allow_other_host: true
  end

  def create
    @document = ClubDocument.new(document_params.merge(uploaded_by: current_user))

    if @document.save
      redirect_to documents_path(folder_id: @document.document_folder_id), notice: 'Document ajouté.'
    else
      redirect_to documents_path(folder_id: document_params[:document_folder_id]),
                  alert: @document.errors.full_messages.to_sentence
    end
  end

  def update
    document = ClubDocument.find(params.expect(:id))
    if document.update(update_document_params)
      redirect_to documents_path(folder_id: document.document_folder_id), notice: 'Document mis à jour.'
    else
      redirect_to documents_path(folder_id: document.document_folder_id),
                  alert: document.errors.full_messages.to_sentence
    end
  end

  def destroy
    document = ClubDocument.find(params.expect(:id))
    folder_id = document.document_folder_id
    document.destroy!
    redirect_to documents_path(folder_id:), notice: 'Document supprimé.'
  end

  private

  def find_current_folder
    return nil if params[:folder_id].blank?

    @folders.find_by(id: params[:folder_id])
  end

  def load_documents
    scope = ClubDocument.includes(:document_folder).with_attached_file.visible_to(current_user).ordered
    if @query.present?
      visible_ids = @folders.pluck(:id)
      scope.where(document_folder_id: [nil, *visible_ids]).where('LOWER(title) LIKE ?', "%#{@query.downcase}%")
    else
      scope.where(document_folder: @current_folder)
    end
  end

  def document_params
    params.expect(club_document: %i[title document_folder_id file private])
  end

  def update_document_params
    params.expect(club_document: %i[title private])
  end

  def require_editorial_manager!
    return if current_user&.editorial_manager?

    redirect_to documents_path, alert: "Accès réservé à l'équipe communication."
  end
end

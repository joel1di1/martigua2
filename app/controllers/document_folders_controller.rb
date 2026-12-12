# frozen_string_literal: true

class DocumentFoldersController < ApplicationController
  before_action :require_editorial_manager!
  before_action :set_folder, only: %i[update destroy]

  def create
    folder = DocumentFolder.new(folder_params)
    if folder.save
      redirect_to documents_path(folder_id: folder.id), notice: "Dossier « #{folder.name} » créé."
    else
      redirect_to documents_path, alert: folder.errors.full_messages.to_sentence
    end
  end

  def update
    if @folder.update(folder_params)
      redirect_to documents_path(folder_id: params[:redirect_folder_id].presence), notice: 'Dossier mis à jour.'
    else
      redirect_to documents_path, alert: @folder.errors.full_messages.to_sentence
    end
  end

  def destroy
    @folder.destroy!
    redirect_to documents_path, notice: 'Dossier supprimé (les documents ont été déplacés à la racine).'
  end

  private

  def set_folder
    @folder = DocumentFolder.find(params.expect(:id))
  end

  def folder_params
    params.expect(document_folder: %i[name private])
  end

  def require_editorial_manager!
    return if current_user&.editorial_manager?

    redirect_to documents_path, alert: "Accès réservé à l'équipe communication."
  end
end

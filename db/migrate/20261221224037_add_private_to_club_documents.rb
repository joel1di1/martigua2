# frozen_string_literal: true

class AddPrivateToClubDocuments < ActiveRecord::Migration[8.1]
  def change
    add_column :club_documents, :private, :boolean, default: false, null: false
  end
end

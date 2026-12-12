# frozen_string_literal: true

class CreateClubDocuments < ActiveRecord::Migration[8.1]
  def change
    create_table :document_folders do |t|
      t.string :name, null: false
      t.boolean :private, null: false, default: false

      t.timestamps
    end

    add_index :document_folders, :name, unique: true

    create_table :club_documents do |t|
      t.references :document_folder, null: true, foreign_key: { on_delete: :nullify }
      t.references :uploaded_by, null: true, foreign_key: { to_table: :users, on_delete: :nullify }
      t.string :title, null: false

      t.timestamps
    end
  end
end

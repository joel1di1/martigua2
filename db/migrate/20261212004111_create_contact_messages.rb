# frozen_string_literal: true

class CreateContactMessages < ActiveRecord::Migration[8.1]
  def change
    create_table :contact_messages do |t|
      t.string :first_name
      t.string :last_name
      t.string :email, null: false
      t.string :subject, null: false
      t.text :body, null: false
      t.datetime :handled_at
      t.references :handled_by, null: true, foreign_key: { to_table: :users, on_delete: :nullify }

      t.timestamps
    end

    add_index :contact_messages, :handled_at
    add_index :contact_messages, :created_at
  end
end

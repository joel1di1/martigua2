# frozen_string_literal: true

class AddNonceToContactMessages < ActiveRecord::Migration[8.1]
  def change
    add_column :contact_messages, :nonce, :string
    add_index :contact_messages, :nonce, unique: true
  end
end

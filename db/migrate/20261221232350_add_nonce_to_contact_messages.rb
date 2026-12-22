# frozen_string_literal: true

class AddNonceToContactMessages < ActiveRecord::Migration[8.1]
  disable_ddl_transaction!

  def change
    add_column :contact_messages, :nonce, :string
    add_index :contact_messages, :nonce, unique: true, algorithm: :concurrently, if_not_exists: true
  end
end

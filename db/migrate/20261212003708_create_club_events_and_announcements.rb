# frozen_string_literal: true

class CreateClubEventsAndAnnouncements < ActiveRecord::Migration[8.1]
  def change
    create_table :club_events do |t|
      t.references :author, null: true, foreign_key: { to_table: :users, on_delete: :nullify }
      t.string :title, null: false
      t.text :description
      t.string :category
      t.string :location
      t.datetime :starts_at, null: false
      t.datetime :ends_at

      t.timestamps
    end

    add_index :club_events, :starts_at

    create_table :club_announcements do |t|
      t.references :author, null: true, foreign_key: { to_table: :users, on_delete: :nullify }
      t.string :title, null: false
      t.text :body, null: false

      t.timestamps
    end

    add_index :club_announcements, :created_at

    add_column :users, :last_announcement_seen_at, :datetime
  end
end

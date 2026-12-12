# frozen_string_literal: true

class CreateNewsArticles < ActiveRecord::Migration[8.1]
  def change
    create_table :news_articles do |t|
      t.references :author, null: true, foreign_key: { to_table: :users, on_delete: :nullify }
      t.string :title, null: false
      t.text :body, null: false
      t.string :category
      t.string :emoji
      t.datetime :published_at, null: false

      t.timestamps
    end

    add_index :news_articles, :published_at
    add_index :news_articles, :category
  end
end

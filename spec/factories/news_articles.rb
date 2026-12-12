# frozen_string_literal: true

FactoryBot.define do
  factory :news_article do
    title { Faker::Lorem.sentence(word_count: 5) }
    body { Faker::Lorem.paragraph(sentence_count: 3) }
    category { 'Club' }
    emoji { '📰' }
    published_at { 1.day.ago }
  end
end

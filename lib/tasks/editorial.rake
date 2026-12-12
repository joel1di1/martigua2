# frozen_string_literal: true

namespace :editorial do
  desc 'Import initial news articles from content/seed_news.yml (idempotent by title)'
  task seed_news: :environment do
    articles = YAML.safe_load_file(Rails.root.join('content/seed_news.yml'), permitted_classes: [Date])
    articles.each do |attrs|
      NewsArticle.find_or_create_by!(title: attrs['title']) { |article| article.assign_attributes(attrs) }
    end
  end
end

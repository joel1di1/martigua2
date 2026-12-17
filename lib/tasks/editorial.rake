# frozen_string_literal: true

namespace :editorial do
  desc 'Import initial news articles from content/seed_news.yml (idempotent by title)'
  task seed_news: :environment do
    articles = YAML.safe_load_file(Rails.root.join('content/seed_news.yml'), permitted_classes: [Date])
    articles.each do |attrs|
      NewsArticle.find_or_create_by!(title: attrs['title']) { |article| article.assign_attributes(attrs) }
    end
  end

  desc 'Import initial shop products from content/boutique/*.md (idempotent by slug)'
  task seed_shop: :environment do
    EditorialContent.products.each do |doc|
      product = ShopProduct.find_or_create_by!(slug: doc[:slug]) do |p|
        p.assign_attributes(
          name: doc[:name], price_cents: ShopProduct.parse_price_cents(doc[:price]), description: doc.body,
          colors: Array(doc[:colors]).join('; '), sizes: Array(doc[:sizes]).join('; '),
          buy_url: doc[:buy_url].presence, position: doc[:order].to_i, available: doc[:available] != false
        )
      end

      image_path = doc[:image].present? ? Rails.root.join('app/assets/images', doc[:image]) : nil
      next if product.photos.attached? || image_path.blank? || !image_path.exist?

      product.photos.attach(io: image_path.open, filename: image_path.basename.to_s)
    end
  end
end

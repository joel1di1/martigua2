# frozen_string_literal: true

require 'rails_helper'

RSpec.describe EditorialContent do
  describe '.load' do
    it 'parses frontmatter and markdown body from content/site.md' do
      doc = EditorialContent.load('site')

      expect(doc[:club_name]).to eq('Martigua Handball')
      expect(doc[:stats].size).to eq(4)
      expect(doc.body).to include('1978')
      expect(doc.html).to include('<p>')
    end
  end

  describe '.products' do
    it 'returns available products ordered by order' do
      products = EditorialContent.products

      expect(products.pluck(:slug)).to include('t-shirts-2026', 'chaussettes-2026', 'gourde-martigua')
      expect(products.map { |p| p[:order].to_i }).to eq(products.map { |p| p[:order].to_i }.sort)
    end
  end

  describe '.find_product' do
    it 'finds a product by slug and returns nil for unknown slugs' do
      expect(EditorialContent.find_product('t-shirts-2026')[:name]).to eq('T-shirts 2026')
      expect(EditorialContent.find_product('inexistant')).to be_nil
    end
  end
end

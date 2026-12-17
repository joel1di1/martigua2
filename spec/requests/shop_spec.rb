# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Shop' do
  let!(:tshirt) do
    ShopProduct.create!(
      name: 'T-shirts 2026',
      slug: 't-shirts-2026',
      price_cents: 2500,
      description: 'Modèle Stanley Stella Blaster 2.0, disponible en trois couleurs.',
      colors: 'Blanc; Beige; Noir',
      sizes: 'S; M; L; XL',
      buy_url: 'https://futur.martigua.org/collect/description/785712-j-t-shirts-2026',
      position: 1,
      available: true
    )
  end

  before do
    ShopProduct.create!(name: 'Article masqué', slug: 'masque', price_cents: 1000, available: false)
  end

  describe 'GET /boutique' do
    it 'renders available products and hides unavailable ones' do
      get shop_path

      expect(response).to have_http_status(:ok)
      expect(response.body).to include('T-shirts 2026')
      expect(response.body).not_to include('Article masqué')
    end
  end

  describe 'GET /boutique/:slug' do
    it 'renders the product detail page with AssoConnect CTA' do
      get shop_product_path(tshirt.slug)

      expect(response).to have_http_status(:ok)
      expect(response.body).to include('Stanley Stella Blaster 2.0')
      expect(response.body).to include('Commander sur AssoConnect')
    end

    it 'redirects to the shop list when the product does not exist or is hidden' do
      get shop_product_path('unknown-item')
      expect(response).to redirect_to(shop_path)

      get shop_product_path('masque')
      expect(response).to redirect_to(shop_path)
    end
  end
end

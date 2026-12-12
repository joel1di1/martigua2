# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Shop' do
  describe 'GET /boutique' do
    it 'renders the shop product list' do
      get shop_path

      expect(response).to have_http_status(:ok)
      expect(response.body).to include('T-shirts 2026')
      expect(response.body).to include('Gourde Martigua')
    end
  end

  describe 'GET /boutique/:slug' do
    it 'renders the product detail page' do
      get shop_product_path('t-shirts-2026')

      expect(response).to have_http_status(:ok)
      expect(response.body).to include('Stanley Stella Blaster 2.0')
      expect(response.body).to include('Acheter')
    end

    it 'redirects to the shop list when the product does not exist' do
      get shop_product_path('unknown-item')

      expect(response).to redirect_to(shop_path)
    end
  end
end

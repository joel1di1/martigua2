# frozen_string_literal: true

require 'rails_helper'

RSpec.describe ShopOrder do
  describe 'ShopProduct price_euros conversion' do
    it 'stores price_cents from price_euros and formats display_price' do
      product = ShopProduct.create!(name: 'T-shirt', price_euros: '25')
      expect(product.price_cents).to eq(2500)
      expect(product.display_price).to eq('25 €')

      product.update!(price_euros: '12,50')
      expect(product.price_cents).to eq(1250)
      expect(product.display_price).to eq('12,50 €')
    end
  end

  describe '#mark_paid!' do
    let(:order) do
      ShopOrder.create!(
        buyer_first_name: 'Jean',
        buyer_last_name: 'Dupont',
        buyer_email: 'jean@example.com',
        player_name: 'Léo Dupont',
        player_category: 'U11',
        total_cents: 2500
      )
    end

    it 'transitions pending order to paid only once (idempotent)' do
      expect(order.mark_paid!(helloasso_order_id: 'HA-123')).to be(true)
      expect(order.reload).to be_paid
      expect(order.helloasso_order_id).to eq('HA-123')
      expect(order.paid_at).to be_present

      expect(order.mark_paid!(helloasso_order_id: 'HA-999')).to be(false)
      expect(order.reload.helloasso_order_id).to eq('HA-123')
    end
  end
end

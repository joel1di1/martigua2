# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Editorial::ShopOrders' do
  let(:club) { create(:club) }
  let(:com_user) do
    create(:user).tap { |u| ClubAdminRole.create!(club:, user: u, name: ClubAdminRole::COMMUNICATION) }
  end
  let(:regular_user) { create(:user) }
  let!(:paid_order) do
    order = ShopOrder.create!(
      buyer_first_name: 'Jean', buyer_last_name: 'Dupont', buyer_email: 'jean@example.com',
      player_name: 'Léo Dupont', player_category: 'U11',
      total_cents: 5000, status: 'paid', paid_at: 1.hour.ago
    )
    order.items.create!(product_name: 'T-shirts 2026', color: 'Noir', size: 'L', quantity: 2, unit_price_cents: 2500)
    order
  end

  it 'forbids regular users' do
    sign_in regular_user, scope: :user
    get editorial_shop_orders_path

    expect(response).to redirect_to(root_path)
  end

  it 'lists paid orders, marks delivered, and exports CSV' do
    sign_in com_user, scope: :user

    get editorial_shop_orders_path
    expect(response).to have_http_status(:ok)
    expect(response.body).to include(paid_order.reference, 'T-shirts 2026', 'Léo Dupont', 'U11')

    patch mark_delivered_editorial_shop_order_path(paid_order)
    expect(paid_order.reload).to be_delivered

    get editorial_shop_orders_path(format: :csv)
    expect(response.media_type).to eq('text/csv')
    expect(response.body).to include(paid_order.reference, 'Noir', 'L', 'Léo Dupont', 'U11')
  end
end

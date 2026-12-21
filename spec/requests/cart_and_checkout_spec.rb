# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Cart & HelloAsso Checkout' do
  include ActiveJob::TestHelper

  let!(:tshirt) do
    ShopProduct.create!(
      name: 'T-shirts 2026',
      slug: 't-shirts-2026',
      price_cents: 2500,
      colors: 'Blanc; Noir',
      sizes: 'M; L',
      available: true
    )
  end

  around do |example|
    prev = %w[HELLOASSO_CLIENT_ID HELLOASSO_CLIENT_SECRET HELLOASSO_ORG_SLUG HELLOASSO_SANDBOX].index_with { |k| ENV.fetch(k, nil) }
    ENV['HELLOASSO_CLIENT_ID'] = 'test-client'
    ENV['HELLOASSO_CLIENT_SECRET'] = 'test-secret'
    ENV['HELLOASSO_ORG_SLUG'] = 'martigua-test'
    ENV['HELLOASSO_SANDBOX'] = 'true'
    example.run
  ensure
    prev.each { |k, v| ENV[k] = v }
  end

  it 'adds, updates and removes cart items' do
    get shop_product_path(tshirt.slug)
    expect(response.body).to include('Ajouter au panier')

    post add_item_cart_path, params: { product_id: tshirt.id, color: 'Noir', size: 'L', quantity: 2 }
    expect(response).to redirect_to(cart_path)

    get cart_path
    expect(response.body).to include('T-shirts 2026', 'Noir · L', '50 €')

    patch update_item_cart_path, params: { index: 0, quantity: 3 }
    get cart_path
    expect(response.body).to include('75 €')

    delete remove_item_cart_path(index: 0)
    get cart_path
    expect(response.body).to include('Votre panier est vide')
  end

  it 'creates a HelloAsso checkout intent and confirms the order on return' do
    post add_item_cart_path, params: { product_id: tshirt.id, color: 'Noir', size: 'L', quantity: 3 }

    fake_client = instance_double(Helloasso::Client)
    allow(Helloasso::Client).to receive(:new).and_return(fake_client)
    allow(fake_client).to receive(:create_checkout_intent).and_return(
      'id' => 9876,
      'redirectUrl' => 'https://checkout.helloasso-sandbox.com/redirect/9876'
    )

    expect do
      post shop_orders_path, params: {
        shop_order: {
          buyer_first_name: 'Jean', buyer_last_name: 'Dupont', buyer_email: 'jean@example.com',
          player_name: 'Léo Dupont', player_category: 'U11'
        }
      }
    end.to change(ShopOrder, :count).by(1)

    order = ShopOrder.last
    expect(response).to redirect_to('https://checkout.helloasso-sandbox.com/redirect/9876')
    expect(order.total_cents).to eq(7500)
    expect(order).to have_attributes(player_name: 'Léo Dupont', player_category: 'U11')

    allow(fake_client).to receive(:fetch_checkout_intent).with('9876').and_return(
      'id' => 9876,
      'order' => { 'id' => 555_111 }
    )

    expect do
      get helloasso_return_shop_order_path(order.public_token)
    end.to have_enqueued_mail(ShopOrderMailer, :confirmation)

    expect(order.reload).to be_paid
    expect(order.helloasso_order_id).to eq('555111')
  end

  it 'shows player name and category on the confirmation page and email' do
    order = ShopOrder.create!(
      buyer_first_name: 'Jean', buyer_last_name: 'Dupont', buyer_email: 'jean@example.com',
      player_name: 'Léo Dupont', player_category: 'U11', total_cents: 2500
    )

    get shop_order_path(order.public_token)
    expect(response.body).to include('Léo Dupont', 'U11')

    mail = ShopOrderMailer.confirmation(order)
    expect(mail.text_part.decoded).to include('Pour : Léo Dupont (U11)')
    expect(mail.html_part.decoded).to include('Léo Dupont', 'U11')
  end

  it 'rejects checkout when player name or category is blank' do
    post add_item_cart_path, params: { product_id: tshirt.id, color: 'Noir', size: 'L', quantity: 1 }
    expect(Helloasso::Client).not_to receive(:new)

    expect do
      post shop_orders_path, params: {
        shop_order: {
          buyer_first_name: 'Jean', buyer_last_name: 'Dupont', buyer_email: 'jean@example.com',
          player_name: '', player_category: ''
        }
      }
    end.not_to change(ShopOrder, :count)

    expect(response).to redirect_to(cart_path)
    expect(flash[:alert]).to include('Nom du joueur / de la joueuse', 'Catégorie')
  end

  it 'verifies payment via HelloAsso API on webhook and ignores forged unpaid webhooks' do
    order = ShopOrder.create!(
      buyer_first_name: 'Alice', buyer_last_name: 'Martin', buyer_email: 'alice@example.com',
      player_name: 'Zoé Martin', player_category: 'SF1', total_cents: 2500, helloasso_checkout_intent_id: '4242'
    )
    fake_client = instance_double(Helloasso::Client)
    allow(Helloasso::Client).to receive(:new).and_return(fake_client)

    # Forged webhook while HelloAsso says no order exists yet
    allow(fake_client).to receive(:fetch_checkout_intent).with('4242').and_return('id' => 4242)
    post helloasso_webhook_path,
         params: { eventType: 'Order', metadata: { shop_order_id: order.id } }.to_json,
         headers: { 'CONTENT_TYPE' => 'application/json' }
    expect(response).to have_http_status(:ok)
    expect(order.reload).not_to be_paid

    # Real webhook once HelloAsso confirms order
    allow(fake_client).to receive(:fetch_checkout_intent).with('4242').and_return('id' => 4242, 'order' => { 'id' => 777 })
    post helloasso_webhook_path,
         params: { eventType: 'Order', metadata: { shop_order_id: order.id } }.to_json,
         headers: { 'CONTENT_TYPE' => 'application/json' }
    expect(order.reload).to be_paid
    expect(order.helloasso_order_id).to eq('777')
  end
end

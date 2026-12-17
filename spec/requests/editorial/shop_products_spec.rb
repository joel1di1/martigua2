# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Editorial::ShopProducts' do
  let(:club) { create(:club) }
  let(:regular_user) { create(:user) }
  let(:com_user) do
    create(:user).tap { |u| ClubAdminRole.create!(club:, user: u, name: ClubAdminRole::COMMUNICATION) }
  end
  let(:sample_photo) do
    Rack::Test::UploadedFile.new(
      Rails.root.join('app/assets/images/editorial/boutique/gourde.jpg'),
      'image/jpeg'
    )
  end

  it 'forbids regular users' do
    sign_in regular_user, scope: :user
    get editorial_shop_products_path

    expect(response).to redirect_to(root_path)
  end

  it 'allows communication role to create, update, manage photos, and delete products' do
    sign_in com_user, scope: :user

    expect do
      post editorial_shop_products_path, params: {
        shop_product: {
          name: 'Sweat Martigua 2026',
          price_euros: '45',
          description: 'Sweat capuche noir et jaune.',
          colors: 'Noir, Jaune',
          sizes: 'S; M; L',
          buy_url: 'https://futur.martigua.org/collect/sweat',
          position: 1,
          available: true,
          photos: [sample_photo]
        }
      }
    end.to change(ShopProduct, :count).by(1)

    product = ShopProduct.find_by!(slug: 'sweat-martigua-2026')
    expect(product.photos.attachments.size).to eq(1)
    expect(product.colors_list).to eq(%w[Noir Jaune])
    expect(product.sizes_list).to eq(%w[S M L])

    patch editorial_shop_product_path(product), params: {
      shop_product: { price_euros: '42', photos: [sample_photo] }
    }
    expect(product.reload.price_cents).to eq(4200)
    expect(product.photos.attachments.size).to eq(2)

    delete destroy_photo_editorial_shop_product_path(product, attachment_id: product.photos.attachments.first.id)
    expect(product.reload.photos.attachments.size).to eq(1)

    expect { delete editorial_shop_product_path(product) }.to change(ShopProduct, :count).by(-1)
  end

  it 'rejects unsafe buy_url schemes' do
    sign_in com_user, scope: :user

    expect do
      post editorial_shop_products_path, params: {
        shop_product: { name: 'Bad URL', buy_url: 'javascript:alert(1)' }
      }
    end.not_to change(ShopProduct, :count)

    expect(response).to have_http_status(:unprocessable_content)
  end

  it 'reorders products up and down even when positions are tied' do
    sign_in com_user, scope: :user
    first = ShopProduct.create!(name: 'Premier', position: 1)
    second = ShopProduct.create!(name: 'Deuxième', position: 1)
    third = ShopProduct.create!(name: 'Troisième', position: 5)

    patch move_editorial_shop_product_path(second, direction: 'up')
    expect(ShopProduct.ordered.pluck(:id)).to eq([second.id, first.id, third.id])

    patch move_editorial_shop_product_path(second, direction: 'down')
    expect(ShopProduct.ordered.pluck(:id)).to eq([first.id, second.id, third.id])
  end
end

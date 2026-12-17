# frozen_string_literal: true

class CartsController < ApplicationController
  skip_before_action :authenticate_user!

  layout 'public'

  def show
    @cart = ShopCart.new(session)
    @items = @cart.items
    @buyer = default_buyer
  end

  def add_item
    product = ShopProduct.available.find(params.expect(:product_id))
    return redirect_to shop_product_path(product.slug), alert: "Cet article n'est pas encore commandable en ligne." unless product.price_cents.to_i.positive?

    ShopCart.new(session).add(
      product_id: product.id,
      color: params[:color],
      size: params[:size],
      quantity: params[:quantity].presence || 1
    )

    redirect_to cart_path, notice: "« #{product.name} » ajouté au panier."
  end

  def update_item
    ShopCart.new(session).update_quantity(params.expect(:index), params.expect(:quantity))
    redirect_to cart_path
  end

  def remove_item
    ShopCart.new(session).remove(params.expect(:index))
    redirect_to cart_path, notice: 'Article retiré du panier.'
  end

  private

  def default_buyer
    return {} unless user_signed_in?

    {
      first_name: current_user.first_name,
      last_name: current_user.last_name,
      email: current_user.email
    }
  end
end

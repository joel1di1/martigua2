# frozen_string_literal: true

class ShopController < ApplicationController
  skip_before_action :authenticate_user!

  layout 'public'

  def index
    @products = EditorialContent.products
  end

  def show
    @product = EditorialContent.find_product(params[:slug])
    return if @product.present?

    redirect_to shop_path, alert: 'Article introuvable.'
  end
end

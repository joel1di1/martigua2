# frozen_string_literal: true

class ShopController < ApplicationController
  skip_before_action :authenticate_user!

  layout 'public'

  def index
    @products = ShopProduct.available.ordered.with_attached_photos
  end

  def show
    @product = ShopProduct.available.with_attached_photos.find_by(slug: params[:slug])
    return if @product.present?

    redirect_to shop_path, alert: 'Article introuvable.'
  end
end

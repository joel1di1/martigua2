# frozen_string_literal: true

module Editorial
  class ShopProductsController < BaseController
    before_action :set_product, only: %i[edit update destroy destroy_photo move]

    def index
      @products = ShopProduct.ordered.with_attached_photos
    end

    def new
      next_position = (ShopProduct.maximum(:position) || 0) + 1
      @product = ShopProduct.new(position: next_position, available: true)
    end

    def edit; end

    def create
      @product = ShopProduct.new(product_attributes)
      attach_new_photos(@product)

      if @product.save
        redirect_to editorial_shop_products_path, notice: 'Article ajouté à la boutique.'
      else
        render :new, status: :unprocessable_content
      end
    end

    def update
      if @product.update(product_attributes)
        attach_new_photos(@product)
        redirect_to editorial_shop_products_path, notice: 'Article mis à jour.'
      else
        render :edit, status: :unprocessable_content
      end
    end

    def destroy
      @product.destroy!
      redirect_to editorial_shop_products_path, notice: 'Article supprimé.'
    end

    def destroy_photo
      attachment = @product.photos.attachments.find(params.expect(:attachment_id))
      attachment.purge
      redirect_to edit_editorial_shop_product_path(@product), notice: 'Photo supprimée.'
    end

    def move
      @product.move!(params[:direction])
      redirect_to editorial_shop_products_path
    end

    private

    def set_product
      @product = ShopProduct.find(params.expect(:id))
    end

    def product_attributes
      params.expect(shop_product: %i[name price_euros description colors sizes buy_url position available])
    end

    def attach_new_photos(product)
      files = Array(params.dig(:shop_product, :photos)).compact_blank
      product.photos.attach(files) if files.present?
    end
  end
end

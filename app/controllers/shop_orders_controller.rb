# frozen_string_literal: true

class ShopOrdersController < ApplicationController
  skip_before_action :authenticate_user!

  layout 'public'

  def show
    @order = ShopOrder.includes(:items).find_by!(public_token: params.expect(:token))
  end

  def create
    return redirect_to cart_path, alert: "Le paiement HelloAsso n'est pas encore activé." unless Helloasso::Client.configured?

    cart = ShopCart.new(session)
    return redirect_to cart_path, alert: 'Votre panier est vide.' if cart.empty?

    order = build_order(cart)
    return redirect_to cart_path, alert: order.errors.full_messages.to_sentence unless order.save

    intent = Helloasso::Client.new.create_checkout_intent(
      order:,
      return_url: helloasso_return_shop_order_url(order.public_token),
      back_url: cart_url,
      error_url: helloasso_error_shop_order_url(order.public_token)
    )

    order.update!(helloasso_checkout_intent_id: intent['id'].to_s)
    redirect_to intent.fetch('redirectUrl'), allow_other_host: true
  rescue Helloasso::Error => e
    Rails.logger.error("[HelloAsso] checkout error: #{e.message}")
    order&.update(status: 'failed')
    redirect_to cart_path, alert: 'Impossible de démarrer le paiement HelloAsso pour le moment. Réessayez.'
  end

  def helloasso_return
    order = ShopOrder.find_by!(public_token: params.expect(:token))

    if !order.paid? && order.helloasso_checkout_intent_id.present? && Helloasso::Client.configured?
      intent = Helloasso::Client.new.fetch_checkout_intent(order.helloasso_checkout_intent_id)
      if intent.dig('order', 'id').present?
        order.mark_paid!(helloasso_order_id: intent.dig('order', 'id').to_s)
        ShopCart.new(session).clear!
      end
    elsif order.paid?
      ShopCart.new(session).clear!
    end

    redirect_to shop_order_path(order.public_token)
  rescue Helloasso::Error => e
    Rails.logger.error("[HelloAsso] return verification error: #{e.message}")
    redirect_to shop_order_path(order.public_token)
  end

  def helloasso_error
    order = ShopOrder.find_by!(public_token: params.expect(:token))
    order.update!(status: 'failed') if order.status == 'pending'
    redirect_to cart_path, alert: 'Le paiement a été annulé ou a échoué. Votre panier est conservé.'
  end

  private

  def build_order(cart)
    items = cart.items
    order = ShopOrder.new(
      buyer_params.merge(
        user: current_user,
        total_cents: items.sum(&:line_total_cents),
        status: 'pending'
      )
    )
    items.each do |item|
      order.items.build(
        shop_product: item.product,
        product_name: item.product.name,
        color: item.color,
        size: item.size,
        quantity: item.quantity,
        unit_price_cents: item.unit_price_cents
      )
    end
    order
  end

  def buyer_params
    params.expect(shop_order: %i[buyer_first_name buyer_last_name buyer_email player_name player_category])
  end
end

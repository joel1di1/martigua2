# frozen_string_literal: true

module Webhooks
  class HelloassoController < ApplicationController
    skip_before_action :authenticate_user!
    skip_forgery_protection

    def create
      return head :ok unless Helloasso::Client.configured?

      payload = JSON.parse(request.raw_post)
      return head :ok unless %w[Order Payment].include?(payload['eventType'])

      order_id = payload.dig('metadata', 'shop_order_id') || payload.dig('data', 'metadata', 'shop_order_id')
      return head :ok if order_id.blank?

      order = ShopOrder.find_by(id: order_id)
      return head :ok if order.blank? || order.paid? || order.helloasso_checkout_intent_id.blank?

      # Always re-verify with HelloAsso API so unauthenticated webhook POSTs cannot forge payment.
      intent = Helloasso::Client.new.fetch_checkout_intent(order.helloasso_checkout_intent_id)
      helloasso_order_id = intent.dig('order', 'id')
      order.mark_paid!(helloasso_order_id: helloasso_order_id.to_s) if helloasso_order_id.present?

      head :ok
    rescue JSON::ParserError, Helloasso::Error => e
      Rails.logger.warn("[HelloAsso] webhook ignored: #{e.message}")
      head :ok
    end
  end
end

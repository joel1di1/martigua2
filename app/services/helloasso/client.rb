# frozen_string_literal: true

require 'net/http'
require 'json'

module Helloasso
  class Error < StandardError; end

  class Client
    PROD_BASE_URL = 'https://api.helloasso.com'
    SANDBOX_BASE_URL = 'https://api.helloasso-sandbox.com'

    def self.configured?
      ENV['HELLOASSO_CLIENT_ID'].present? &&
        ENV['HELLOASSO_CLIENT_SECRET'].present? &&
        ENV['HELLOASSO_ORG_SLUG'].present?
    end

    def self.sandbox?
      ENV['HELLOASSO_SANDBOX'] == 'true'
    end

    def initialize(
      client_id: ENV.fetch('HELLOASSO_CLIENT_ID'),
      client_secret: ENV.fetch('HELLOASSO_CLIENT_SECRET'),
      org_slug: ENV.fetch('HELLOASSO_ORG_SLUG'),
      sandbox: self.class.sandbox?
    )
      @client_id = client_id
      @client_secret = client_secret
      @org_slug = org_slug
      @base_url = sandbox ? SANDBOX_BASE_URL : PROD_BASE_URL
    end

    def create_checkout_intent(order:, return_url:, back_url:, error_url:)
      payload = {
        totalAmount: order.total_cents,
        initialAmount: order.total_cents,
        itemName: order.summary_label,
        backUrl: back_url,
        errorUrl: error_url,
        returnUrl: return_url,
        containsDonation: false,
        payer: {
          firstName: order.buyer_first_name,
          lastName: order.buyer_last_name,
          email: order.buyer_email
        },
        metadata: {
          shop_order_id: order.id,
          reference: order.reference
        }
      }

      post_json("/v5/organizations/#{@org_slug}/checkout-intents", payload)
    end

    def fetch_checkout_intent(checkout_intent_id)
      get_json("/v5/organizations/#{@org_slug}/checkout-intents/#{checkout_intent_id}")
    end

    private

    def access_token
      @access_token ||= begin
        uri = URI("#{@base_url}/oauth2/token")
        req = Net::HTTP::Post.new(uri)
        req.set_form_data(
          grant_type: 'client_credentials',
          client_id: @client_id,
          client_secret: @client_secret
        )
        data = execute(uri, req)
        data['access_token'] || raise(Error, 'HelloAsso token manquant')
      end
    end

    def get_json(path)
      uri = URI("#{@base_url}#{path}")
      req = Net::HTTP::Get.new(uri)
      req['Authorization'] = "Bearer #{access_token}"
      req['Accept'] = 'application/json'
      execute(uri, req)
    end

    def post_json(path, payload)
      uri = URI("#{@base_url}#{path}")
      req = Net::HTTP::Post.new(uri)
      req['Authorization'] = "Bearer #{access_token}"
      req['Content-Type'] = 'application/json'
      req['Accept'] = 'application/json'
      req.body = JSON.generate(payload)
      execute(uri, req)
    end

    def execute(uri, req)
      res = Net::HTTP.start(uri.host, uri.port, use_ssl: uri.scheme == 'https', open_timeout: 5, read_timeout: 15) do |http|
        http.request(req)
      end

      parsed = res.body.present? ? JSON.parse(res.body) : {}
      return parsed if res.is_a?(Net::HTTPSuccess)

      raise Error, "HelloAsso HTTP #{res.code}: #{parsed['message'] || parsed['errors'] || res.body}"
    rescue JSON::ParserError
      raise Error, "HelloAsso HTTP #{res.code}: réponse invalide"
    end
  end
end

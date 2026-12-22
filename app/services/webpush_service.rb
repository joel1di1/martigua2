# frozen_string_literal: true

class WebpushService
  # payload = { title: 'Hello', body: 'World' }
  def self.send_notification(subscription,
                             icon: ActionController::Base.helpers.asset_path('editorial/logo.png'),
                             **payload)
    payload[:icon] = icon

    WebPush.payload_send(
      message: payload.to_json,
      endpoint: subscription.endpoint,
      p256dh: subscription.p256dh_key,
      auth: subscription.auth_key,
      vapid: {
        subject: 'https://www.martigua.org',
        public_key: ENV.fetch('VAPID_PUBLIC_KEY', nil),
        private_key: ENV.fetch('VAPID_PRIVATE_KEY', nil)
      }
    )
  rescue WebPush::InvalidSubscription, WebPush::ExpiredSubscription
    subscription.destroy
  end

  def self.send_notification_to_all_user_subscriptions(user, title:, body:)
    user.webpush_subscriptions.each do |subscription|
      send_notification(subscription, title:, body:)
    end
  end
end

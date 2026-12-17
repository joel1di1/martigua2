# frozen_string_literal: true

class ShopOrderMailer < ApplicationMailer
  def confirmation(order)
    @order = order
    club_email = ENV.fetch(
      'CLUB_CONTACT_EMAIL',
      EditorialContent.load('site').dig(:contact, 'email').presence || 'martiguascl@gmail.com'
    )

    mail(
      to: @order.buyer_email,
      bcc: club_email,
      reply_to: club_email,
      subject: "[Martigua] Confirmation de commande #{@order.reference}"
    )
  end
end

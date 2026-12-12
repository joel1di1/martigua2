# frozen_string_literal: true

class ContactMailer < ApplicationMailer
  def contact_email(first_name:, last_name:, email:, subject:, message:)
    @first_name = first_name
    @last_name = last_name
    @sender_email = email
    @subject = subject
    @message = message

    club_email = ENV.fetch('CLUB_CONTACT_EMAIL', EditorialContent.load('site').dig(:contact, 'email').presence || 'martiguascl@gmail.com')

    mail(
      to: club_email,
      reply_to: @sender_email,
      subject: "[Martigua] #{@subject} — #{@first_name} #{@last_name}".strip
    )
  end
end

# frozen_string_literal: true

class ContactsController < ApplicationController
  skip_before_action :authenticate_user!

  def create
    # Honeypot: silently accept spam bots without persisting or sending mail.
    return redirect_to root_path(anchor: 'contact'), notice: 'Message envoyé ! Le club vous répondra rapidement.' if contact_params[:website].present?

    contact_message = ContactMessage.new(
      first_name: contact_params[:first_name].to_s.strip,
      last_name: contact_params[:last_name].to_s.strip,
      email: contact_params[:email].to_s.strip,
      subject: contact_params[:subject].to_s.strip.presence || 'Contact site web',
      body: contact_params[:message].to_s.strip
    )

    return redirect_to root_path(anchor: 'contact'), alert: 'Indiquez votre email et votre message.' unless contact_message.save

    ContactMailer.contact_email(
      first_name: contact_message.first_name,
      last_name: contact_message.last_name,
      email: contact_message.email,
      subject: contact_message.subject,
      message: contact_message.body
    ).deliver_later

    redirect_to root_path(anchor: 'contact'), notice: 'Message envoyé ! Le club vous répondra rapidement.'
  end

  private

  def contact_params
    params.fetch(:contact, {}).permit(:first_name, :last_name, :email, :subject, :message, :website)
  end
end

# frozen_string_literal: true

class ContactsController < ApplicationController
  SENT_NOTICE = 'Message envoyé ! Le club vous répondra rapidement.'
  RELOAD_ALERT = 'Ce formulaire a déjà été envoyé. Rechargez la page pour envoyer un nouveau message.'

  skip_before_action :authenticate_user!

  def create
    nonce = ContactMessage.nonce_from_form_token(contact_params[:token])
    # Bots (honeypot filled, missing/forged/expired token, submitted too fast): fake success, nothing saved or sent.
    return redirect_to root_path(anchor: 'contact'), notice: SENT_NOTICE if contact_params[:website].present? || nonce.nil?

    contact_message = ContactMessage.new(
      first_name: contact_params[:first_name].to_s.strip,
      last_name: contact_params[:last_name].to_s.strip,
      email: contact_params[:email].to_s.strip,
      subject: contact_params[:subject].to_s.strip.presence || 'Contact site web',
      body: contact_params[:message].to_s.strip,
      nonce:
    )

    unless contact_message.save
      alert = contact_message.errors.of_kind?(:nonce, :taken) ? RELOAD_ALERT : 'Vérifiez votre email et votre message.'
      return redirect_to root_path(anchor: 'contact'), alert:
    end

    ContactMailer.contact_email(
      first_name: contact_message.first_name,
      last_name: contact_message.last_name,
      email: contact_message.email,
      subject: contact_message.subject,
      message: contact_message.body
    ).deliver_later

    redirect_to root_path(anchor: 'contact'), notice: SENT_NOTICE
  rescue ActiveRecord::RecordNotUnique
    redirect_to root_path(anchor: 'contact'), alert: RELOAD_ALERT
  end

  private

  def contact_params
    params.fetch(:contact, {}).permit(:first_name, :last_name, :email, :subject, :message, :website, :token)
  end
end

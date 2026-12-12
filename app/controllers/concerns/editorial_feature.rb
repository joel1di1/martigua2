# frozen_string_literal: true

module EditorialFeature
  extend ActiveSupport::Concern

  PREVIEW_COOKIE = :editorial_preview

  included do
    before_action :handle_editorial_preview_param
    helper_method :editorial_site_enabled?
  end

  private

  def editorial_site_enabled?
    return true if editorial_public_flag?
    return true if current_user&.editorial_manager?

    cookies.signed[PREVIEW_COOKIE] == true
  end

  def editorial_public_flag?
    return ENV['EDITORIAL_SITE_PUBLIC'] == 'true' if ENV.key?('EDITORIAL_SITE_PUBLIC')

    !Rails.env.production?
  end

  def handle_editorial_preview_param
    param = params[:editorial_preview].presence
    return if param.blank?

    if param == 'off'
      cookies.delete(PREVIEW_COOKIE)
      return
    end

    token = ENV['EDITORIAL_PREVIEW_TOKEN'].presence
    return if token.blank?
    return unless ActiveSupport::SecurityUtils.secure_compare(param, token)

    cookies.signed[PREVIEW_COOKIE] = { value: true, expires: 14.days.from_now, httponly: true }
  end
end

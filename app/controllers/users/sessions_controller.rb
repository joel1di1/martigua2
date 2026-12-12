# frozen_string_literal: true

module Users
  class SessionsController < Devise::SessionsController
    include SendsLoginLinks

    rate_limit to: 5, within: 1.minute, only: :create
    prepend_before_action :send_login_links_if_passwordless, only: :create # rubocop:disable Rails/LexicallyScopedActionFilter

    protected

    def after_sign_in_path_for(resource)
      stored_location_for(resource) ||
        (resource.sections.first ? section_path(resource.sections.first) : root_path)
    end
  end
end

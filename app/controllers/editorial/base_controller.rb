# frozen_string_literal: true

module Editorial
  class BaseController < ApplicationController
    offers_new_design

    before_action :require_editorial_manager!

    private

    def require_editorial_manager!
      return if current_user&.editorial_manager?

      redirect_to root_path, alert: "Accès réservé à l'équipe communication."
    end
  end
end

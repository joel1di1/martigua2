# frozen_string_literal: true

class VisitorsController < ApplicationController
  skip_before_action :authenticate_user!

  layout :visitors_layout, only: %i[index]

  def index
    return render_legacy_home unless editorial_site_enabled?

    return redirect_to section_path(current_user.sections.first) if params[:user_token].present? && user_signed_in? && current_user.sections.any?

    @site = EditorialContent.load('site')
    @teams_doc = EditorialContent.load('equipes')
    @history = EditorialContent.load('histoire')
    @bureau = EditorialContent.load('bureau')
    @tarifs = EditorialContent.load('tarifs')
    @partners = EditorialContent.load('partenaires')
    @agenda_saturday, @agenda_items = EditorialAgenda.weekend_items
    @latest_articles = NewsArticle.published.with_attached_photo.limit(4)
  end

  def privacy; end

  def terms; end

  private

  def visitors_layout
    editorial_site_enabled? ? 'public' : 'application'
  end

  def render_legacy_home
    return redirect_to section_path(current_user.sections.first) if user_signed_in? && current_user.sections.any?

    render :legacy_index
  end
end

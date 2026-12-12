# frozen_string_literal: true

class VisitorsController < ApplicationController
  skip_before_action :authenticate_user!

  layout 'public', only: %i[index]

  def index
    return redirect_to section_path(current_user.sections.first) if params[:user_token].present? && user_signed_in? && current_user.sections.any?

    @site = EditorialContent.load('site')
    @teams_doc = EditorialContent.load('equipes')
    @history = EditorialContent.load('histoire')
    @bureau = EditorialContent.load('bureau')
    @tarifs = EditorialContent.load('tarifs')
    @partners = EditorialContent.load('partenaires')
    @agenda_items = EditorialAgenda.upcoming_items(limit: 8)
    @latest_articles = defined?(NewsArticle) ? NewsArticle.published.limit(4) : []
  end

  def privacy; end
end

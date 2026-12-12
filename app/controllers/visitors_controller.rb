# frozen_string_literal: true

class VisitorsController < ApplicationController
  skip_before_action :authenticate_user!

  layout 'public', only: %i[index]

  def index
    @site = EditorialContent.load('site')
    @teams_doc = EditorialContent.load('equipes')
    @history = EditorialContent.load('histoire')
    @bureau = EditorialContent.load('bureau')
    @tarifs = EditorialContent.load('tarifs')
    @partners = EditorialContent.load('partenaires')
    @upcoming_matches = EditorialAgenda.upcoming_matches(limit: 8)
    @latest_articles = defined?(NewsArticle) ? NewsArticle.published.limit(4) : []
  end

  def privacy; end
end

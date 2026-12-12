# frozen_string_literal: true

class NewsArticlesController < ApplicationController
  skip_before_action :authenticate_user!

  layout 'public'

  def index
    @categories = NewsArticle.published.reorder(nil).distinct.where.not(category: [nil, '']).pluck(:category).sort
    @selected_category = params[:category].presence
    @articles = NewsArticle.published.by_category(@selected_category).with_attached_photo.page(params[:page]).per(12)
  end

  def show
    @article = NewsArticle.published.find(params.expect(:id))
  end
end

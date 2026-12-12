# frozen_string_literal: true

module Editorial
  class NewsArticlesController < BaseController
    before_action :set_article, only: %i[edit update destroy]

    def index
      @articles = NewsArticle.order(published_at: :desc).with_attached_photo.page(params[:page]).per(20)
    end

    def new
      @article = NewsArticle.new(published_at: Time.current)
    end

    def edit; end

    def create
      @article = NewsArticle.new(article_params.merge(author: current_user))

      if @article.save
        redirect_to editorial_news_articles_path, notice: 'Actualité publiée.'
      else
        render :new, status: :unprocessable_content
      end
    end

    def update
      if @article.update(article_params)
        redirect_to editorial_news_articles_path, notice: 'Actualité mise à jour.'
      else
        render :edit, status: :unprocessable_content
      end
    end

    def destroy
      @article.destroy!
      redirect_to editorial_news_articles_path, notice: 'Actualité supprimée.'
    end

    private

    def set_article
      @article = NewsArticle.find(params.expect(:id))
    end

    def article_params
      params.expect(news_article: %i[title body category emoji published_at photo])
    end
  end
end

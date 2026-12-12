# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'NewsArticles' do
  let(:club_article) { create(:news_article, title: 'Bienvenue au Martigua', category: 'Club', published_at: 2.days.ago) }

  before do
    club_article
    create(:news_article, title: 'Victoire Seniors', category: 'Match', published_at: 1.day.ago)
    create(:news_article, title: 'Brouillon futur', category: 'Club', published_at: 2.days.from_now)
  end

  describe 'GET /actualites' do
    it 'lists published articles and hides future ones' do
      get news_articles_path

      expect(response).to have_http_status(:ok)
      expect(response.body).to include('Bienvenue au Martigua', 'Victoire Seniors')
      expect(response.body).not_to include('Brouillon futur')
    end

    it 'filters articles by category' do
      get news_articles_path(category: 'Match')

      expect(response).to have_http_status(:ok)
      expect(response.body).to include('Victoire Seniors')
      expect(response.body).not_to include('Bienvenue au Martigua')
    end
  end

  describe 'GET /actualites/:id' do
    it 'displays a published article' do
      get news_article_path(club_article)

      expect(response).to have_http_status(:ok)
      expect(response.body).to include('Bienvenue au Martigua')
    end
  end

  describe 'Editorial CRUD (/editorial/actualites)' do
    let(:club) { create(:club) }
    let(:regular_user) { create(:user) }
    let(:com_user) do
      create(:user).tap { |u| ClubAdminRole.create!(club:, user: u, name: ClubAdminRole::COMMUNICATION) }
    end

    it 'forbids regular users' do
      sign_in regular_user, scope: :user
      get editorial_news_articles_path

      expect(response).to redirect_to(root_path)
    end

    it 'allows communication role to create, update and delete articles' do
      sign_in com_user, scope: :user

      expect do
        post editorial_news_articles_path, params: {
          news_article: { title: 'Nouvelle saison', body: 'Reprise en septembre.', category: 'Club', emoji: '🎉' }
        }
      end.to change(NewsArticle, :count).by(1)

      created = NewsArticle.find_by!(title: 'Nouvelle saison')
      patch editorial_news_article_path(created), params: { news_article: { title: 'Nouvelle saison 2027' } }
      expect(created.reload.title).to eq('Nouvelle saison 2027')

      expect do
        delete editorial_news_article_path(created)
      end.to change(NewsArticle, :count).by(-1)
    end
  end
end

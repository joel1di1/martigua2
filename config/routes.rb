# frozen_string_literal: true

# rubocop:disable-next Metrics/BlockLength
Rails.application.routes.draw do
  resources :sections, only: %i[show] do
    resources :duty_tasks do
      collection do
        get 'leaderboard'
      end
    end
    resources :section_user_invitations, path: 'user_invitations', only: %i[new show create index]
    resources :trainings do
      resources :users, only: [] do
        get 'training_presence' => 'training_presences#show'
      end
      member do
        get 'presence_validation'
        post 'invitations'
        post 'cancellation'
        post 'repeat'
        delete 'uncancel'
      end
    end
    resources :absences, only: %i[index]
    resources :users, path: 'members' do
      resources :trainings, only: [] do
        resources :training_presences, only: %i[create show]
        delete 'training_presences' => 'training_presences#destroy'
        post 'confirm_presence' => 'training_presences#confirm_presence'
      end
      resources :absences, only: %i[index create edit update destroy new]
      resources :contact_emails, only: %i[create destroy] do
        post :resend_link, on: :member
      end
      match 'training_presences', via: %i[get post]
      match 'match_availabilities', via: %i[get post]
    end

    resources :participations_renewal, only: %i[index create]

    resources :groups do
      post 'users' => 'groups#add_users', as: 'add_users'
      resources :users, only: [:destroy]
    end
    resources :matches do
      member do
        post :selection
        resources :selections, only: [:destroy]
        post 'invitations'
      end
    end
    resource :championship_ffhb_import, only: %i[new create]
    resources :championships do
      member do
        get :merge_calendar_form
        post :merge_calendar
        patch :update_group
      end
      resources :matches
      resources :enrolled_team_championships, only: %i[index create destroy]
      resources :burns, only: %i[index create destroy]
    end
    resources :championship_groups do
      member do
        post :add_championship
        delete :remove_championship
      end
    end
    resources :days, only: %i[create update] do
      resources :selections, only: [:index]
    end
    resources :calendars, only: %i[index create edit update]
    resources :locations, only: [:create]
    resources :teams
    resources :channels do
      resources :messages, only: %i[create destroy]
    end
    resources :events, only: %i[index]
    resources :player_stats, only: %i[index] do
      collection do
        patch 'associate_player'
      end
    end
    resources :participations, only: %i[update]

    patch 'player_ffhb_association'
    delete 'dissociate_player'
    delete 'dissociate_all_players'
  end

  resources :club_admin_roles, only: %i[index show]

  resources :clubs, only: %i[index show] do
    resources :sections, only: %i[index new create destroy edit update]
  end

  devise_for :users, except: %i[show], controllers: { sessions: 'users/sessions', passwords: 'users/passwords' }

  resource :login_link, only: %i[new create]
  resource :design_preference, only: :update

  resources :users, only: %i[show edit update] do
    resources :absences, only: %i[new create edit update destroy]
    resources :contact_emails, only: %i[create destroy] do
      post :resend_link, on: :member
    end
    member do
      match 'training_presences', via: %i[get post]
      match 'match_availabilities', via: %i[get post]
    end
  end

  resources :messages, only: [] do
    collection do
      post 'mark_as_read'
    end
  end

  resources :webpush_subscriptions, only: [:create], constraints: { format: :json }

  authenticate :user, ->(u) { u.super_admin? } do
    mount MissionControl::Jobs::Engine, at: '/jobs'
  end

  root to: 'visitors#index'
  get 'confidentialite' => 'visitors#privacy', as: :privacy
  get 'cgv' => 'visitors#terms', as: :terms
  get 'boutique' => 'shop#index', as: :shop
  get 'boutique/:slug' => 'shop#show', as: :shop_product
  resource :cart, path: 'panier', only: %i[show] do
    post :add_item
    patch :update_item
    delete :remove_item
  end
  resources :shop_orders, path: 'boutique/commandes', param: :token, only: %i[create show] do
    member do
      get :helloasso_return
      get :helloasso_error
    end
  end
  post 'webhooks/helloasso' => 'webhooks/helloasso#create', as: :helloasso_webhook
  post 'contact' => 'contacts#create', as: :contact

  resources :news_articles, path: 'actualites', only: %i[index show]
  resources :documents, only: %i[index show create update destroy]
  resources :document_folders, only: %i[create update destroy]
  resources :club_announcements, path: 'announcements', only: %i[index] do
    collection do
      post :dismiss
    end
  end

  namespace :editorial do
    resources :news_articles, path: 'actualites', except: %i[show]
    resources :club_events, path: 'events', except: %i[show]
    resources :club_announcements, path: 'announcements', except: %i[show]
    resources :shop_products, path: 'boutique', except: %i[show] do
      member do
        patch :move
        delete 'photos/:attachment_id', action: :destroy_photo, as: :destroy_photo
      end
    end
    resources :shop_orders, path: 'commandes', only: %i[index] do
      member do
        patch :mark_delivered
      end
    end
    resources :contact_messages, path: 'messages', only: %i[index destroy] do
      member do
        patch :mark_handled
      end
    end
    resources :roles, only: %i[index create destroy]
  end

  # Reachable at /up, returns 200 when the app boots with no exceptions, 500 otherwise.
  # Used by load balancers and uptime monitors (see config.silence_healthcheck_path).
  get 'up' => 'rails/health#show', as: :rails_health_check

  get 'switch_user', to: 'switch_user#set_current_user'
  get 'switch_user/remember_user', to: 'switch_user#remember_user'
end

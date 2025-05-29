Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check
  mount MissionControl::Jobs::Engine, at: "/jobs"

  devise_for :users, skip: :omniauth_callbacks,
   controllers: {
    registrations: "users/registrations",
    confirmations: "users/confirmations",
    passwords: "users/passwords",
    sessions: "users/sessions",
    unlocks: "users/unlocks"
  }

  authenticated :user do
    root "users/questions#index", as: :user_root
  end

  root "pages#home"
  get "terms_of_use", to: "pages#terms_of_use"
  get "privacy_policy", to: "pages#privacy_policy"
  get "cities", to: "cities#index"

  namespace :admin do
    resources :questions do
      resources :tags
      resources :choices
    end
    resources :achievements
  end

  scope module: :users do
    resources :billing_portals, only: :index
    resources :checkouts, only: [ :index, :create ]
    resources :contests, only: [ :new, :index, :create, :show ] do
      resources :contest_questions, only: [:show ]
      get :result
      collection do
        get :faq
        get :select
        get :custom
      end
    end
    resources :favorites, only: [ :create, :destroy ]
    resources :questions, only: [ :index, :show ] do
      collection do
        get :summary
        get "favorites", to: "questions#favorites"
      end
      resources :submissions
      resources :solutions do
        resources :votes, except: [ :show ]
      end
    end
    get "/challenges", to: "challenges#index"
    get "/profile", to: "profiles#profile"
    get "/rank", to: "profiles#rank"
    get "/ranking", to: "rankings#show"
    get "sign_up/success", to: "sign_ups#success"
    get "/users/:id", to: "users#show", as: :user_profile
  end

  devise_for :users, only: :omniauth_callbacks, controllers: { omniauth_callbacks: "users/omniauth_callbacks" }

  namespace :stripe do
    resources :webhooks, only: :create
  end
end

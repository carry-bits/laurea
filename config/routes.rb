Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  devise_for :users, skip: :omniauth_callbacks,
   controllers: {
    registrations: "users/registrations",
    confirmations: "users/confirmations",
    passwords: "users/passwords",
    sessions: "users/sessions",
    unlocks: "users/unlocks"
  }

  root "pages#home"

  namespace :admin do
    resources :questions do
      resources :tags
      resources :choices
    end
  end

  namespace :users do
    resources :questions, only: [:index, :show] do
      resources :submissions
    end

    get "/profile", to: "profiles#profile"
    get "/rank", to: "profiles#rank"
  end

  devise_for :users, only: :omniauth_callbacks, controllers: { omniauth_callbacks: "users/omniauth_callbacks" }
end

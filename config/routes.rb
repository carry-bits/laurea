Rails.application.routes.draw do
  get 'up' => 'rails/health#show', as: :rails_health_check

  devise_for :users, controllers: {
    registrations: 'users/registrations',
    confirmations: 'users/confirmations',
    passwords: 'users/passwords',
    sessions: 'users/sessions',
    unlocks: 'users/unlocks'
  }

  root 'pages#home'

  namespace :admin do
    resources :questions do
      resources :tags
      resources :choices
    end
  end

  namespace :users do
    resources :questions, only: [:index, :show] do
      post 'submit_answer', on: :member, as: 'submit_answer'
    end
  end
end

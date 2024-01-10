Rails.application.routes.draw do
  get 'up' => 'rails/health#show', as: :rails_health_check

  devise_for :users, skip: :omniauth_callbacks,
                     controllers: {
                       registrations: 'users/registrations',
                       confirmations: 'users/confirmations',
                       passwords: 'users/passwords',
                       sessions: 'users/sessions',
                       unlocks: 'users/unlocks'
                     }

  root 'pages#home'
end

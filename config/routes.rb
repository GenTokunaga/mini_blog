Rails.application.routes.draw do
  devise_for :users, controllers: {
    registrations: 'users/registrations',
    sessions: 'users/sessions'
  }
  
  resources :users, only: [:show]
  resources :posts, only: [:index, :new, :create]

  root "posts#index"
end

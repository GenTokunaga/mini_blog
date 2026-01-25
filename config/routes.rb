Rails.application.routes.draw do
  devise_for :users, controllers: {
    registrations: 'users/registrations',
    sessions: 'users/sessions',
  }

  root 'posts#index'

  resources :users, only: %i[show]
  resources :follows, only: %i[create destroy]
  resources :posts, only: %i[index new create] do
    resources :likes, only: %i[index create destroy]
    resources :comments, only: %i[new create]
  end
end

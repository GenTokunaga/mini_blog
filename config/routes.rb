Rails.application.routes.draw do
  devise_for :users, controllers: {
    # TODO: 今は何を使っているかを明示するために記載。のちに削除
    registrations: 'users/registrations',
    sessions: 'users/sessions',
  }

  root 'posts#index'

  resources :users, only: %i[show]
  resources :posts, only: %i[index new create]
  resources :follows, only: %i[create destroy]
  resources :likes, only: %i[create destroy]
end

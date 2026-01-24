Rails.application.routes.draw do
  devise_for :users, controllers: {
    # TODO: 今は何を使っているかを明示するために記載。のちに削除
    registrations: 'users/registrations',
    sessions: 'users/sessions',
  }

  root 'posts#index'

  resources :users, only: %i[show]
  resources :follows, only: %i[create destroy]
  resources :posts, only: %i[index new create] do
    resources :likes, only: %i[index create destroy]
  end
end

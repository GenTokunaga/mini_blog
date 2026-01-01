Rails.application.routes.draw do
  get "/", to: "posts#index"
end

Rails.application.routes.draw do
  root "posts#index", as: "root"
  get "/posts/new", to: "posts#new" # トップ画面から登録ボタン押下で動作
  post "/posts", to: "posts#create" # new.html登録時に動作するルート
end

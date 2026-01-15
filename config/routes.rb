Rails.application.routes.draw do
  root "sessions#new"

  resources :tasks
  resources :users do
    member do
      get "edit_password"
      patch "update_password"
      get "unsubscribe"   # shows the unsubscribe page
      delete "withdraw"   # performs the actual deletion

    end
end

  get "/login", to: "sessions#new"
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy"
end

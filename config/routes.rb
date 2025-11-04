Rails.application.routes.draw do
  devise_for :users
  root to: "muda_actions#index"

  resources :muda_actions, only: [:index, :new, :create]
end

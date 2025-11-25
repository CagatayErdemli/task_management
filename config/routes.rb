Rails.application.routes.draw do
  devise_for :users
  
  root "tasks#index"
  
  
  resources :tasks do
    resources :comments, only: [:create, :destroy]
  end

  resources :categories, only: [:index, :show]
end
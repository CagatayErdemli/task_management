Rails.application.routes.draw do

  devise_for :users

  root to: "home#index"
  
  

  # Tüm Task ve Comment rotalarını bu blokla tanımladım.
  resources :tasks do
    resources :comments, only: [:create, :destroy]
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
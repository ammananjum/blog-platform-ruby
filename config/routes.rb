Rails.application.routes.draw do
  devise_for :users

  # Slug-based post routes, nested with comments
  resources :posts, param: :slug do
    resources :comments, only: [:create, :destroy]
  end

  # Root path
  root to: "home#index"

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end

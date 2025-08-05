Rails.application.routes.draw do
  devise_for :duenos
  devise_for :users

  root "home#index"

  namespace :api do
    resources :categories, param: :slug do
      resources :products, param: :slug
    end
  end

  get "*path", to: "home#index" # Redirect innexisitng URLs to index route. Useful when handling with React Router components without interfering with Rails routes
end

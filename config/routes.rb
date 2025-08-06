Rails.application.routes.draw do
  devise_for :duenos
  devise_for :users

  root "home#index"

  namespace :api do
    resources :categories, param: :slug do
      resources :products, param: :slug
    end
  end
end

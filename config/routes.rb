Rails.application.routes.draw do
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)
  devise_for :users

  root "pages#top"
  resources :products, only: [:index, :show] do
    resource :favorite, only: [:create, :destroy]
    resources :reviews, only: [:create, :destroy]
  end
end

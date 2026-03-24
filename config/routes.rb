Rails.application.routes.draw do
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)
  devise_for :users, controllers: { omniauth_callbacks: "users/omniauth_callbacks" },
                     skip: [:registrations, :passwords, :sessions]
  devise_scope :user do
    delete "sign_out", to: "devise/sessions#destroy", as: :destroy_user_session
  end

  root "pages#top"
  resources :products, only: [:index, :show] do
    resource :favorite, only: [:create, :destroy]
    resources :reviews, only: [:create, :destroy]
  end
end

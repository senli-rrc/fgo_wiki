Rails.application.routes.draw do
  get "/about", to: "pages#about", as: "about"
  # get "traits/index"
  # get "traits/show"
  # get "rarities/index"
  # get "rarities/show"
  # get "classes/index"
  # get "classes/show"
  # get "servants/index"
  # get "servants/show"
  # devise_for :admin_users, ActiveAdmin::Devise.config
  # ActiveAdmin.routes(self)
  # devise_for :users
  # # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # # Can be used by load balancers and uptime monitors to verify that the app is live.
  # get "up" => "rails/health#show", as: :rails_health_check

  # # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # # Defines the root path route ("/")
  # # root "posts#index"
  devise_for :users
  ActiveAdmin.routes(self)

  root "servants#index"

    resources :servants, only: [ :index, :show ] do
      collection do
        get "search"
      end
    end

  # resources :servants, only: [ :index, :show ]
  resources :classes, only: [ :index, :show ]
  resources :rarities, only: [ :index, :show ]
  resources :traits, only: [ :index, :show ]

  get "/dashboard", to: "pages#dashboard"
end

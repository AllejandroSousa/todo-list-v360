Rails.application.routes.draw do
  get "upcoming", to: "upcoming#index"
  devise_for :users

  authenticated :user do
    root "dashboard#inbox", as: :authenticated_root
    get "inbox", to: "dashboard#inbox"
    get "today", to: "dashboard#today"
    get "settings", to: "settings#index"
    resources :tasks, only: [:create, :update, :destroy]
    resources :projects, only: [:show, :create, :update, :destroy]
  end

  unauthenticated do
    root "home#index", as: :unauthenticated_root
  end

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end

Rails.application.routes.draw do
  devise_for :users

  # Authenticated Dashboard Routes
  get "inbox", to: "dashboard#inbox"
  get "today", to: "dashboard#today"
  get "upcoming", to: "upcoming#index"
  get "filters-labels", to: "filters_labels#index", as: :filters_labels
  get "settings", to: "settings#index"
  resource :settings, only: [:edit] do
    patch :update_preferences
    patch :update_email
    patch :update_password
  end
  get "help/filters", to: "help#filters"
  resources :tasks, only: [:show, :new, :create, :update, :destroy, :edit] do
    resources :comments, only: [:create, :destroy]
    member do
      get :activity
      post :duplicate
    end
  end
  resources :projects, only: [:show, :create, :update, :destroy]
  resources :labels, only: [:create, :update, :destroy, :show]
  resources :filters, only: [:create, :update, :destroy, :show]

  authenticated :user do
    root "dashboard#inbox", as: :authenticated_root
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

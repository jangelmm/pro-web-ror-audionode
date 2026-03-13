Rails.application.routes.draw do
  get "artists/index"
  get "artists/show"
  get "artists/new"
  get "artists/edit"
  get "genres/index"
  get "genres/show"
  get "genres/new"
  get "genres/edit"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"

  resources :genres do
    resources :artists, only: [ :new, :create, :destroy, :edit, :update ]
  end

  root "genres#index"
end

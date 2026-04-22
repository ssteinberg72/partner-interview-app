Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    resources :projects, only: [ :index, :show ] do
      resources :project_services, only: [ :create ]
      post :report_preview, on: :member
    end

    resources :service_types, only: [ :index ]
    resources :project_services, only: [ :show, :update ]
  end

  root "pages#home"

  # SPA fallback for Vue Router history mode. Keep API and Rails internal paths
  # handled by their own routes.
  get "*path", to: "pages#home", constraints: lambda { |request|
    request.format.html? && !request.path.start_with?("/api", "/rails")
  }
end

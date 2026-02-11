Rails.application.routes.draw do
  # Root
  root "home#index"

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # Dashboard
  get "/dashboard", to: "dashboard#index"

  # PageViews (Postgres)
  resources :page_views, only: [:index, :create]

  # EmailEvents (Mongoid)
  resources :email_events, only: [:index]

  # Webhook for email events
  post "/webhooks/email_event", to: "webhooks#email_event"
end

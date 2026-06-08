Rails.application.routes.draw do
  devise_scope :user do
    get "/users/sign_out" => "devise/sessions#destroy"
  end

  devise_for :users

  resources :receipts, path: "home" do
    post :review, on: :member
    resources :ratings, only: [ :create ]
    resources :comments, only: [ :create, :edit, :update, :destroy ]
  end

  resources :saved_receipts, only: [ :create, :destroy ]

  get  "/dashboard",          to: "dashboard#index",           as: :dashboard
  get  "/dashboard/saved",    to: "dashboard#saved",           as: :saved_dashboard
  get  "/dashboard/settings", to: "dashboard#settings",        as: :settings_dashboard
  patch "/dashboard/settings", to: "dashboard#update_settings", as: :update_settings_dashboard

  namespace :admin do
    root to: "dashboard#index"
    resources :users, only: [ :index, :update ]
    resources :receipts, only: [ :index, :destroy ]
    resources :comments, only: [ :index, :destroy ]
    resources :categories
  end

  get "up" => "rails/health#show", as: :rails_health_check

  root "receipts#index"
end

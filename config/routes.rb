Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  # --- Autenticación con Devise ---
  namespace :api, defaults: { format: :json } do
    devise_for :users,
      path: '',
      path_names: {
        sign_in: 'users/sign_in',
        sign_out: 'users/sign_out',
        registration: 'users'
      },
      controllers: {
        sessions: 'api/sessions',
        registrations: 'api/registrations'
      }

    # --- Rutas de tu API ---
    resources :menu_items, only: [:index]
    resources :order_items, only: [:create, :update, :destroy]
    resources :customer_orders, only: [:index, :show, :create, :update, :destroy]
    resources :orders, only: [:create]
  end
end

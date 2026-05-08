Rails.application.routes.draw do
  get "dashboard/index"
 # Devise routes (login, registro, etc.)
  devise_for :users

  # Ruta principal (Dashboard)
  root to: "dashboard#index"

  # Recursos de hábitos
  resources :habits do
    resources :habit_logs, only: [:create, :destroy]
  end

  # Dashboard
  get "dashboard", to: "dashboard#index"
end

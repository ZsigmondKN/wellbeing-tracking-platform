Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  resources :manager_dashboard, only: [:index]
  resources :contact_us, only: [:index]
  # Defines the root path route ("/")
  root "pages#home"
end

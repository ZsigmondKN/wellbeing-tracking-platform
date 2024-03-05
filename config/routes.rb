Rails.application.routes.draw do
  get 'register', to: 'sessions#register', as: 'register_registration'
  post 'users', to: 'sessions#create', as: 'registration'

  get 'backtologin', to: 'sessions#login'

  #️ get 'login', to: 'sessions#new', as: 'login'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  get '/home', to: 'pages#home'

  resources :manager_dashboard, only: [:index]
  resources :contact_us, only: [:index]
  # Defines the root path route ("/")
  root "sessions#login"
end

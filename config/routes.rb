Rails.application.routes.draw do
  get 'register', to: 'users#new'
  post 'users', to: 'users#create', as: 'registration'

  get 'backtologin', to: 'sessions#login'

  #get 'login', to: 'sessions#new', as: 'login'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  get '/home', to: 'pages#home'

  resources :manager_dashboard, only: [:index]
  resources :admin_clients
  resources :contact_us, only: [:index]
  resources :account, only: [:index]
  resources :privacy_policy
  resources :journeys do
    collection do
      get '/admin', to: 'journeys#admin'
      get '/dashboard', to: 'journeys#dashboard'
    end
  end
  resources :wellbeing_surveys, only: [:new, :create]
  get '/wellbeing_surveys', to: redirect('/wellbeing_surveys/new')

  root "pages#home"
end

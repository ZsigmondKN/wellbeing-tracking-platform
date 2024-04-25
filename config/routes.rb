Rails.application.routes.draw do
  resources :pros
  resources :paaaas
  resources :products
  resources :questions
  resources :profile_questions
  get 'password_reset/new'
  resources :password_reset, only: [:new, :create]

  devise_for :users, path: '', path_names: { sign_in: 'login', sign_up: 'register' }

  get 'backtologin', to: 'sessions#login'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'

  get 'register', to: 'users#register', as: 'register'

  get '/home', to: 'pages#home'

  get 'employee_dashboard', to: 'employee_dashboard#index'
  get 'manager_dashboard', to: 'manager_dashboard#index'
  get 'admin_dashboard', to: 'admin_dashboard#index'
  resources :employee_dashboard, only: [:index]
  resources :manager_dashboard, only: [:index]
  resources :admin_dashboard, only: [:index]

  resources :clients
  resources :contact_us, only: [:index]
  resources :account, only: [:index]
  resources :privacy_policy
  resources :journey_surveys do
    collection do
      get '/admin', to: 'journey_surveys#admin'
    end
  end

  resources :users, only: [:new, :create]
  resources :wellbeing_surveys, only: [:new, :create, :index]
  get '/wellbeing_surveys', to: redirect('/wellbeing_surveys/new')
  resources :survey_history, only: [:index]

  root "pages#home"
end

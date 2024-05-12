Rails.application.routes.draw do
  get 'password/edit'
  get 'password/update'
  get 'admin_statistics/index'
  get 'controllername/new'
  get 'controllername/create'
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
  post 'employee_dashboard/update_chart', to: 'employee_dashboard#update_chart'
  get 'manager_dashboard', to: 'manager_dashboard#index'
  get 'admin_dashboard', to: 'admin_dashboard#index'
  # get 'account', to: 'account#index'
  # get 'account/edit', to: 'account#edit'
  get 'account/password', to: 'password#edit'
  patch 'account/password', to: 'password#update'
  get 'account/edit/delete', to: 'account#destroy'
  get 'survey_calendar', to: 'survey_calendar#index'
  resources :support, only: [:index]
  resources :employee_dashboard, only: [:index]
  resources :manager_dashboard, only: [:index]
  resources :admin_dashboard, only: [:index]
  resources :users
  resources :clients
  resources :contact_us, only: [:index]
  resources :account
  resources :privacy_policy
  resources :products
  resources :journey_surveys do
    collection do
      get '/admin', to: 'journey_surveys#admin'
    end
  end
  resources :admin_statistics, only: [:index] 

  resources :users, only: [:new, :create]
  resources :wellbeing_surveys, only: [:new, :create, :index]
  get '/wellbeing_surveys', to: redirect('/wellbeing_surveys/new')
  resources :survey_history, only: [:index]
  resources :employees_list, only: [:index, :show, :new, :create, :destroy]

  get '/view_wellbeing_surveys', to: 'wellbeing_surveys#index'
  get '/wellbeing_surveys/update_chart', to: 'wellbeing_surveys#update_chart'


  root "pages#home"
end

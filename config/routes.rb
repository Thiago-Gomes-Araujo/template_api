Rails.application.routes.draw do
  devise_for :users
  namespace :api do
    namespace :v1 do
      resources :f_orcamentos_festas
      resources :f_festas
      resources :f_locais
      resources :g_pessoas
      resources :a_atleticas
      resources :a_papeis
      resources :a_tipos_usuarios
      resources :g_cidades
      resources :g_estados
    end
  end
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  post 'register', to: 'auth#register'
  post 'login', to: 'auth#login'
  post 'refresh-token', to: 'auth#refresh_token'
  post 'logout', to: 'auth#logout'
  post 'forgot-password', to: 'auth#forgot_password'
  get 'user-profile', to: 'auth#user_profile'
  match 'update-password', to: 'auth#update_password', via: [:put, :patch]
  post 'reset-password', to: 'auth#reset_password'
  
end

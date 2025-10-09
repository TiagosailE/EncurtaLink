Rails.application.routes.draw do
  # A página inicial DEVE ser a de login
  root "sessions#new"

  # Rotas de login e logout
  get "/login", to: "sessions#new"
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  # Rotas de cadastro
  get "/signup", to: "users#new"
  resources :users, only: [:create]

  # Rotas dos links (página principal APÓS o login)
  resources :links
  # Adicione esta linha para os links curtos
  get "/s/:slug", to: "links#redirect", as: :short
end

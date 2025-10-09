class HomeController < ApplicationController
  before_action :require_login

  def index
    # conteúdo opcional
  end

  private

  def require_login
    unless session[:user_id]
      redirect_to login_path, alert: "Faça login para acessar a aplicação."
    end
  end
end
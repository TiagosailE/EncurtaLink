class ApplicationController < ActionController::Base
  before_action :require_login

  private

  def require_login
    unless session[:user_id]
      redirect_to login_path, alert: "Você precisa fazer login para acessar esta página."
    end
  end

  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end
  helper_method :current_user
end

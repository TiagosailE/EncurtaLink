class SessionsController < ApplicationController
  skip_before_action :require_login, only: [:new, :create]

  def new
    # Se o usuário já estiver logado, redireciona para a tela de links
    redirect_to links_path if session[:user_id]
  end

  def create
    user = User.find_by(email_address: params[:email].downcase)
    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      # Redireciona para a tela de links após o login
      redirect_to links_path, notice: "Logado com sucesso."
    else
      flash.now[:alert] = "E-mail ou senha inválidos."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    reset_session
    redirect_to root_path, notice: "Você saiu da conta."
  end
end

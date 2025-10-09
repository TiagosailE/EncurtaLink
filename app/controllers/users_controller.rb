class UsersController < ApplicationController
  skip_before_action :require_login, only: [:new, :create]
  before_action :set_user, only: %i[show edit update destroy]
  before_action :require_same_user, only: %i[edit update destroy]

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      session[:user_id] = @user.id
      redirect_to links_path, notice: "Bem-vindo, sua conta foi criada!"
    else
      flash.now[:alert] = "Não foi possível criar a conta."
      render :new, status: :unprocessable_entity
    end
  end

  def show
    # Perfil do usuário + seus links
    @links = @user.links.order(created_at: :desc)
  end

  def edit; end

  def update
    if @user.update(user_params.except(:password, :password_confirmation).merge(password_params))
      redirect_to user_path(@user), notice: "Perfil atualizado com sucesso."
    else
      flash.now[:alert] = "Não foi possível atualizar o perfil."
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @user.destroy
    reset_session
    redirect_to root_path, notice: "Conta apagada com sucesso."
  end

  private

  def set_user
    @user = User.find_by(id: params[:id])
    unless @user
      redirect_to root_path, alert: "Usuário não existe."
    end
  end

  def require_same_user
    unless current_user == @user
      redirect_to root_path, alert: "Você não pode gerenciar a conta de outro usuário."
    end
  end

  def user_params
    params.require(:user).permit(:name, :email_address, :password, :password_confirmation)
  end

  # Only return password fields if provided
  def password_params
    if params[:user][:password].present?
      params.require(:user).permit(:password, :password_confirmation)
    else
      {}
    end
  end
end

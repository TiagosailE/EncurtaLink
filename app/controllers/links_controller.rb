class LinksController < ApplicationController
  before_action :require_login, except: [:redirect] # Permite acesso público ao redirect
  before_action :set_link, only: %i[show edit update destroy]
  before_action :require_ownership, only: %i[edit update destroy show]

  def index
    @links = current_user.links.order(created_at: :desc)
  end

  def new
    @link = current_user.links.build
  end

  def create
    @link = current_user.links.build(link_params)
    if @link.save
      redirect_to links_path, notice: "Link encurtado com sucesso!"
    else
      flash.now[:alert] = "Erro ao criar link."
      render :new, status: :unprocessable_entity
    end
  end

  def show
  end

  def edit
  end

  def update
    if @link.update(link_params)
      redirect_to link_path(@link), notice: "Link atualizado."
    else
      flash.now[:alert] = "Não foi possível atualizar."
      render :edit, status: :unprocessable_entity
    end
  end

  # Nova ação para redirecionar o link curto
  def redirect
    @link = Link.find_by(slug: params[:slug])
    if @link
      @link.increment!(:visits)
      redirect_to @link.original_url, allow_other_host: true
    else
      redirect_to root_path, alert: "Link não encontrado."
    end
  end

  def destroy
    @link.destroy
    redirect_to links_path, notice: "Link deletado."
  end

  private

  def set_link
    @link = Link.find_by(id: params[:id])
    redirect_to links_path, alert: "Link não encontrado." unless @link
  end

  def require_ownership
    unless @link.user == current_user
      redirect_to links_path, alert: "Você não pode manusear links de outros usuários."
    end
  end

  def link_params
    params.require(:link).permit(:original_url, :title)
  end

  def require_login
    unless session[:user_id]
      redirect_to login_path, alert: "Você precisa estar logado para acessar essa página."
    end
  end
end

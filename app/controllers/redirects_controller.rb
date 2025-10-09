class RedirectsController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:show] # opcional
  def show
    slug = params[:slug]
    link = Link.find_by(slug: slug)
    if link
      # Incrementa contador de visitas
      link.increment!(:visits)
      redirect_to link.original_url, allow_other_host: true
    else
      redirect_to root_path, alert: "Link encurtado não encontrado."
    end
  end
end

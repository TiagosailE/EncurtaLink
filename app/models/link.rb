class Link < ApplicationRecord
  belongs_to :user

  before_validation :generate_slug, on: :create
  validates :original_url, presence: true, format: { with: /\Ahttps?:\/\/.+\z/, message: "deve começar com http:// ou https://" }
  validates :slug, presence: true, uniqueness: true, format: { with: /\A[a-zA-Z0-9_-]{4,}\z/, message: "inválido" }

  def short_url(host)
    "#{host}/#{slug}"
  end

  private

  def generate_slug
    return if slug.present?

    # Gera um slug legível e curto, tenta garantir unicidade
    charset = [('a'..'z'), ('A'..'Z'), (0..9)].map(&:to_a).flatten
    begin
      self.slug = 6.times.map { charset.sample }.join
    end while self.class.exists?(slug: slug)
  end
end

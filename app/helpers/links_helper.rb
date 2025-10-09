module LinksHelper
  def short_link_for(link)
    short_url(slug: link.slug)
  end
end

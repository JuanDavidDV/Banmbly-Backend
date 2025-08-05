class HomeController < ApplicationController
  include Rails.application.routes.url_helpers  # remeber to update this in production environment inside config folder

  def index
    @categories = Category.all

    render json: @categories.map { |category|
      {
        id: category.id,
        name: category.name,
        slug: category.slug,
        image_url: category.image_url
      }
    }
  end
end

class HomeController < ApplicationController
  include Rails.application.routes.url_helpers  # remeber to update this in production environment inside config folder

  def index
    @categories = Category.all
    render json: @categories
  end
end

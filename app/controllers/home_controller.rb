class HomeController < ApplicationController
  def index
    @categories = Category.all
    serialized = CategorySerializer.new(@categories).serializable_hash
    render json: serialized[:data].map { |category| category[:attributes] }
  end
end

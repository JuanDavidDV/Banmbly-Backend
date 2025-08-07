class Api::ProductsController < ApplicationController
  def index
    @category = Category.find_by!(slug: params[:category_slug])
    @products = @category.products

    serialized = ProductSerializer.new(@products).serializable_hash
    render json: serialized[:data].map { |product| product[:attributes] }
  end
end

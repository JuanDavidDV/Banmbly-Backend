class Api::ProductsController < ApplicationController
  def index
    @category = Category.find_by!(slug: params[:category_slug])
    @products = @category.products

    serialized = ProductSerializer.new(@products).serializable_hash
    render json: serialized[:data].map { |product| product[:attributes] }
  end

  def show
    @product = Product.find_by!(slug: params[:slug])

    serialized = ProductSerializer.new(@product).serializable_hash
    render json: serialized[:data][:attributes]
  end
end

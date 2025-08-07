class Api::CategoriesController < ApplicationController
  def index
    @category =  Category.find_by!(slug: params[:category_slug])
    serialized = CategorySerializer.new(@category).serializable_hash

    render json: serialized[:data][:attributes]
  end
end

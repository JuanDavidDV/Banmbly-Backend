class Api::CategoriesController < ApplicationController
  def show
    @category =  Category.find_by!(slug: params[:slug])
    serialized = CategorySerializer.new(@category).serializable_hash

    render json: serialized[:data][:attributes]
  end
end

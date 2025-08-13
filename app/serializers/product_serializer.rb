class ProductSerializer
  include JSONAPI::Serializer
  attributes :id, :name, :image_url, :slug, :code, :description_body
end

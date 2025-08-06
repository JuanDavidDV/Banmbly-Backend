class CategorySerializer
  include JSONAPI::Serializer
  attributes :id, :name, :image, :image_url, :slug
end

class CategorySerializer < ActiveModel::Serializer
  include Rails.application.routes.url_helpers

  attributes :id, :name, :slug, :image_url

  def image_url
    if object.images.attached?
      rails_blob_url(object.images, only_path: true)
    else
      nil
    end
  end
end

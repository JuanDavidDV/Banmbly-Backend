class Category < ApplicationRecord
  has_one_attached :images
  has_many :products

  validates :name, presence: true

  def image_url
    Rails.application.routes.url_helpers.rails_blob_url(images, only_path: true) if images.attached?
  end
end

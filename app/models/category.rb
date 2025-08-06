class Category < ApplicationRecord
  has_one_attached :image
  has_many :products

  validates :name, presence: true

  before_save :slugify

  def image_url
  Rails.application.routes.url_helpers.rails_blob_url(image, disposition: "inline", only_path: false) if image.attached?
  end

  private

  def slugify
    self.slug = name.parameterize
  end
end

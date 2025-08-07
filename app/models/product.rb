class Product < ApplicationRecord
  has_rich_text :description
  has_many_attached :images
  belongs_to :category, optional: true
  has_many :cart_items, dependent: :destroy

  validates :name, presence: true

  before_save :slugify

  def image_url
    if images.attached?
      images.map do |image|
        Rails.application.routes.url_helpers.rails_blob_url(image, disposition: "inline", only_path: false)
      end
    else
      []
    end
  end

  private

  def slugify
    self.slug = name.parameterize
  end
end

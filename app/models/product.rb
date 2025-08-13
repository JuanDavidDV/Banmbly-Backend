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

  def description_body
    description&.body&.to_plain_text || ""  # description&.body: accesses the rich text content’s body safely (avoids errors if description is nil) .to_plain_text: strips all HTML and formatting, returning only raw text. || "": returns an empty string if there’s no description.
  end

  private

  def slugify
    self.slug = name.parameterize
  end
end

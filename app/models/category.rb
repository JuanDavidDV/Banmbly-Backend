class Category < ApplicationRecord
  has_one_attached :images
  has_many :products

  validates :name, presence: true

  before_save :slugify

  private

  def slugify
    self.slug = name.parameterize
  end
end

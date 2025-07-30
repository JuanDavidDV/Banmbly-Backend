class Product < ApplicationRecord
  has_rich_text :description
  has_many_attached :images
  belongs_to :category, optional: true
  has_many :cart_items, dependent: :destroy

  validates :name, presence: true
  validates :price, presence: true
end

class Category < ApplicationRecord
  has_one_attached :images
  has_many :products

  validates :name, precense: true
end

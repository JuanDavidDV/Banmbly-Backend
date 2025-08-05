class Category < ApplicationRecord
  has_one_attached :images
  has_many :products

  validates :name, presence: true
end

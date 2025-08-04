Category.destroy_all
Product.destroy_all
User.destroy_all
Dueno.destroy_all

# This is a hash that maps the catgory names to their records
category_records = {}

# Categories
categories = [
  {
    name: "Sac à Ordures",
    image: "plastic-bag.webp"
  },
  {
    name: "Produits Sanitaires",
    image: "cleaning-products.webp"
  },
  {
    name: "Produits de Papier",
    image: "paper-products.webp"
  },
  {
    name: "Nettoyant et Savons",
    image: "liquid-soaps.jpg"
  },
  {
    name: "Emballage Alimentaire",
    image: "food-packaging.webp"
  },
  {
    name: "Distributeurs de Papier",
    image: "paper-container.webp"
  }
]

# Creates categories
categories.each do |category_attr|
  category = Category.create!(name: category_attr[:name])
  category_records[category.name] = category

  image_path = Rails.root.join("app", "assets", "images", "categories", category_attr[:image])

  if File.exist?(image_path)
    category.images.attach(
      io: File.open(image_path),
      filename: category_attr[:image]
    )
  else
    puts "Image not found for the category: #{category_attr[:name]} at #{image_path}"
  end
end

# Products
products = [
  {
    name: "Bolsa 1",
    price: nil,
    code: "q1w2e3",
    description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
    image_folder: "TrashBags",
    category_name: "Sac à Ordures"
  }
]



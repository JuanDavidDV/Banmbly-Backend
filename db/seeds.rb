Category.destroy_all
Product.destroy_all
User.destroy_all
Dueno.destroy_all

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

# Products
products = [
  {
    name: ""
  }
]

# Creates categories
categories.each do |category_attr|
  category = Category.create!(name: category_attr[:name])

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

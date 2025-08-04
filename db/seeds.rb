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
    name: "Bolsa",
    price: nil,
    code: "q1w2e3",
    description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
    image_folder_category: "TrashBags",
    image_folder_product: "Bolsa",
    category_name: "Sac à Ordures"
  },
  {
    name: "Jabon",
    price: nil,
    code: "q9o9w",
    description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
    image_folder_category: "CleaningProducts",
    image_folder_product: "Jabon",
    category_name: "Produits Sanitaires"
  },
  {
    name: "Guantes",
    price: nil,
    code: "w9i2",
    description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
    image_folder_category: "CleaningProducts",
    image_folder_product: "Guantes",
    category_name: "Produits Sanitaires"
  },
  {
    name: "Toilet Paper",
    price: nil,
    code: "efrf45",
    description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
    image_folder_category: "PaperProducts",
    image_folder_product: "ToiletPaper",
    category_name: "Produits de Papier"
  },
  {
    name: "Kleenex",
    price: nil,
    code: "w93if8",
    description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
    image_folder_category: "PaperProducts",
    image_folder_product: "Kleenex",
    category_name: "Produits de Papier"
  },
  {
    name: "Orange Liquid Soap",
    price: nil,
    code: "d9d9d",
    description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
    image_folder_category: "LiquidSoap",
    image_folder_product: "Orange",
    category_name: "Nettoyant et Savons"
  },
  {
    name: "Box Container",
    price: nil,
    code: "op0d",
    description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
    image_folder_category: "FoodPackaging",
    image_folder_product: "Box",
    category_name: "Emballage Alimentaire"
  },
  {
    name: "Cup Container",
    price: nil,
    code: "di9d9d",
    description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
    image_folder_category: "FoodPackaging",
    image_folder_product: "Cup",
    category_name: "Emballage Alimentaire"
  },
  {
    name: "Toilet Paper Container",
    price: nil,
    code: "we3e3",
    description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
    image_folder_category: "PaperContainer",
    image_folder_product: "LongPaperContainer",
    category_name: "Distributeurs de Papier"
  }
]

products.each do |product_attr|
  category = category_records[product_attr[:category_name]]

  product = Product.create!(
    name: product_attr[:name],
    price: product_attr[:price],
    code: product_attr[:code],
    description: product_attr[:description],
    category: category
  )

  image_folder_path = Rails.root.join("app", "assets", "images", "products", product_attr[:image_folder_category], product_attr[:image_folder_product])

  if Dir.exist?(image_folder_path)
    image_files = Dir.glob("#{image_folder_path}/*.{jpg,jpeg,png,webp}")

    if image_files.empty?
      puts "There were no images found in #{image_folder_path} for product #{product.name}"
    else
      image_files.each do |image_file|
        product.images.attach(
          io: File.open(image_file),
          filename: File.basename(image_file)
        )
      end
    end

  else
    puts "The following image folder was not found: #{image_folder_path} for the product #{product.name}"
  end
end

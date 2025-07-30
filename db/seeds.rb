Category.destroy_all
Product.destroy_all
User.destroy_all
Dueno.destroy_all

# Creates categories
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
  }
]

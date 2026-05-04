# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

Product.create!([
                  { name: "Linen Shirt", description: "Premium summer shirt", price: 79.99, stock: 10 },
                  { name: "Navy Shorts", description: "Elegant tailored shorts", price: 59.99, stock: 15 }
])

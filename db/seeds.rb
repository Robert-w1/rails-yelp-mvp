# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# 1. Clean the database 🗑️
puts "Cleaning database..."
Restaurant.destroy_all

#["chinese", "italian", "japanese", "french", "belgian"]

# 2. Create the instances 🏗️
puts "Creating restaurants..."
Restaurant.create!(name: "Dishoom", address: "7 Boundary St, London E2 7JE", category: "chinese")
puts "Created Dishoom"
Restaurant.create!(name: "Pizza East", address: "56A Shoreditch High St, London E1 6PQ", category: "italian")
puts "Created Pizza East"
Restaurant.create!(name: "Coco Warung", address: "Beach", category: "japanese")
puts "Created Dishoom"
Restaurant.create!(name: "Burger Palace", address: "Den Pasar", category: "french")
puts "Created Pizza East"
Restaurant.create!(name: "Pasta Place", address: "Canggu", category: "belgian")
puts "Created Dishoom"

# 3. Display a message 🎉
puts "Finished! Created #{Restaurant.count} restaurants."

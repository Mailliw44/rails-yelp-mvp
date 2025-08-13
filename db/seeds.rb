# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Cleaning database..."
Restaurant.destroy_all

puts "Creating restaurants..."
Restaurant.create!(name: "carrement rital", address: "saint-herblain", phone_number:"0697 65 87 96", category: "italian")
puts "Created Ristorante"
Restaurant.create!(name: "ritz", address: "Malakoff PARIS", phone_number:"0697 68 80 09", category: "french")
puts "Created Eden Garden"

r1 = Restaurant.create!(name: "Ristorante", address: "Via Roma", category: "italian")
r2 = Restaurant.create!(name: "Eden Garden", address: "Main Street", category: "french")
r3 = Restaurant.create!(name: "pokawa", address: "Via chinatown", category: "chinese")

Review.create!(content: "Great food!", rating: 5, restaurant: r3)
Review.create!(content: "Not bad", rating: 3, restaurant: r1)
Review.create!(content: "Amazing garden!", rating: 4, restaurant: r2)

puts "Finished! Created #{Restaurant.count} restaurants."

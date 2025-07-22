# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# AdminUser.create!(email: 'admin@example.com', password: 'password', password_confirmation: 'password') if Rails.env.development?
require 'json'

# Clear existing data
ServantTrait.destroy_all
Servant.destroy_all
ServantClass.destroy_all
Rarity.destroy_all
Trait.destroy_all

# Load trait data from nice_trait.json
trait_data = JSON.parse(File.read(Rails.root.join('db', 'nice_trait.json')))
trait_data.each do |id, name|
  Trait.create!(id: id.to_i, name: name)
end

# Load servant data from basic_servant.json
servant_data = JSON.parse(File.read(Rails.root.join('db', 'basic_servant.json')))

servant_data.each do |servant|
  # Find or create class
  servant_class = ServantClass.find_or_create_by!(id: servant['classId']) do |c|
    c.name = servant['className']
  end

  # Find or create rarity
  rarity = Rarity.find_or_create_by!(stars: servant['rarity'])

  # Create servant
  new_servant = Servant.create!(
    id: servant['id'],
    collection_no: servant['collectionNo'],
    name: servant['name'],
    original_name: servant['originalName'],
    servant_type: servant['type'],
    flag: servant['flag'],
    class_id: servant_class.id,
    # attribute: servant['attribute'],
    rarity: rarity.id,
    atk_max: servant['atkMax'],
    hp_max: servant['hpMax'],
    face_url: servant['face']
  )

  # Add traits
  servant['traits'].each do |trait|
    trait_record = Trait.find_by(id: trait['id'])
    if trait_record
      ServantTrait.create!(servant: new_servant, trait: trait_record)
    end
  end
end

# Create admin user
User.create!(
  email: 'admin@example.com',
  password: 'password',
  password_confirmation: 'password',
  admin: true
)

puts "Created #{Servant.count} servants"
puts "Created #{ServantClass.count} classes"
puts "Created #{Rarity.count} rarities"
puts "Created #{Trait.count} traits"
puts "Created admin user: admin@example.com / password"

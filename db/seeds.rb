require 'faker'

City.destroy_all
Dogsitter.destroy_all
Dog.destroy_all
Stroll.destroy_all

5.times do
  City.create!(name: Faker::Address.city)
end

cities = City.all

10.times do
  Dogsitter.create!(
    name: Faker::Name.name,
    city: cities.sample
  )
end

10.times do
  Dog.create!(
    name: Faker::Creature::Dog.name,
    city: cities.sample
  )
end

20.times do
  Stroll.create!(
    dogsitter: Dogsitter.all.sample,
    dog: Dog.all.sample
  )
end
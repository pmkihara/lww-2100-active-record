require 'faker'

# Limpar o banco de dados para evitar inserir dados duplicados
puts 'Cleaning db...'
Restaurant.destroy_all # apagar todos os restaurants
puts 'Cleaned!'

# Popular o banco de dados (criar restaurantes)
puts 'Creating restaurants...'
# mequi = Restaurant.new(name: 'Méqui', address: 'Av. Paulista, 1000', rating: 2)
# mequi.save! # save! vai levantar um erro

# bk = Restaurant.new(name: 'Burger King', address: 'Av. Paulista, 2000', rating: 2)
# bk.save!

# Criar 100 restaurantes usando o faker (dados falsos)
100.times do
  restaurant = Restaurant.new(
    name: Faker::Restaurant.name,
    address: Faker::Address.street_address,
    rating: rand(1..5)
  )
  restaurant.save!
end

puts "#{Restaurant.count} restaurants created!"

# Sinalizar o fim da execução
puts 'Done!'

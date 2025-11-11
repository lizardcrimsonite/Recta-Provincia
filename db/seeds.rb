# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
menu_items = [
  {
    name: "Ciabatta Pollo",
    description: "Crujiente pollo frito con coleslaw, lechuga fresca y tomate, BBQ ahumada y mayo-alioli, todo en pan ciabatta artesanal.",
    price: 7500,
    image_url: "ciabatta_pollo.jpg"
  },
  {
    name: "Ciabatta Pulled Pork",
    description: "Delicioso cerdo desmenuzado, cheddar gratinado, pepinillos, aros de cebolla y base lechuga fresca con mayo-tártara.",
    price: 7900,
    image_url: "ciabatta_pulled_pork.jpg"
  },
  {
    name: "Brioche Double Burger",
    description: "Doble burger jugosa, cheddar derretido, tomate, champiñones salteados y cebolla caramelizada, todo bañado en queso azul.",
    price: 8800,
    image_url: "brioche_double.jpg"
  },
  {
    name: "Brioche Wey",
    description: "Doble burger jugosa, guacamole, jalapeños, cebolla morada y crocante de tocino con mayo-chimichurri.",
    price: 8900,
    image_url: "brioche_wey.jpg"
  },
  {
    name: "Brioche Classic",
    description: "Elige entre burger, pollo o cerdo. Acompañado de palta, tomate, cebolla morada y lechuga con spicy mayo.",
    price: 8200,
    image_url: "brioche_classic.jpg"
  },
  {
    name: "Quesadilla Pollo BBQ",
    description: "Tortilla dorada rellena de pollo BBQ, mix de quesos, cebolla y cilantro fresco.",
    price: 7200,
    image_url: "quesadilla_pollo.jpg"
  },
  {
    name: "Quesadilla Carne al Ajillo",
    description: "Trozos de carne al ajillo con pimentón, palta dorada, queso derretido y toque de jalapeño.",
    price: 7400,
    image_url: "quesadilla_carne.jpg"
  },
  {
    name: "Quesadilla Veggie",
    description: "Champiñones, pimentón, choclo, porotos negros, cebolla morada y queso derretido.",
    price: 6900,
    image_url: "quesadilla_veggie.jpg"
  },
  {
    name: "Burrito Cajún",
    description: "Pollo sazonado estilo cajún, arroz, porotos negros, cheddar, lechuga y salsa chipotle.",
    price: 7900,
    image_url: "burrito_cajun.jpg"
  },
  {
    name: "Burrito Carne",
    description: "Carne especiada, arroz, pico de gallo, queso fundido, jalapeños y sour cream.",
    price: 8100,
    image_url: "burrito_carne.jpg"
  },
  {
    name: "Chips & Dips",
    description: "Chips de papas con mix de dips (alioli, BBQ, spicy mayo) y opción de agregar proteína.",
    price: 6500,
    image_url: "chips_dips.jpg"
  }
]

menu_items.each do |item|
  MenuItem.create!(item)
end

puts "✅ Se cargaron #{menu_items.size} platos al menú."

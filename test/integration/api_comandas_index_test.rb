require "test_helper"

class ApiComandasIndexTest < ActionDispatch::IntegrationTest
  setup do
    @menu = MenuItem.create!(name: "Burrito", price: 800)
    @order = Order.create!(name: "Cliente", email: "c@example.com")
    @order.order_items.create!(menu_item: @menu, quantity: 1)
    Comanda.create!(order: @order, status: 'Pendiente')
  end

  test "index returns serialized comandas with nested order and items" do
    get "/api/comandas", as: :json

    assert_response :success
    body = JSON.parse(response.body)
    assert body.is_a?(Array)
    first = body.first
    assert_equal 'Pendiente', first['status']
    assert first['order'].is_a?(Hash)
    assert first['order']['order_items'].is_a?(Array)
    assert_equal @menu.name, first['order']['order_items'].first['menu_item']['name']
  end
end

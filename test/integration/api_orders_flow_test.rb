require "test_helper"

class ApiOrdersFlowTest < ActionDispatch::IntegrationTest
  setup do
    @menu_item = MenuItem.create!(name: "Taco", price: 500)
  end

  test "creates order and comanda (happy path)" do
    payload = {
      order: {
        name: "Cliente Test",
        email: "test@example.com",
        order_items_attributes: [
          { menu_item_id: @menu_item.id, quantity: 2 }
        ]
      }
    }

    post "/api/orders", params: payload, as: :json

    assert_response :created
    body = JSON.parse(response.body)
    assert_equal 'Pedido creado correctamente', body['message']

    assert_equal 1, Order.count
    assert_equal 1, Comanda.count
    order = Order.last
    assert_equal 1, order.order_items.count
    assert_equal @menu_item.id, order.order_items.first.menu_item_id
  end

  test "returns validation errors when invalid" do
    payload = { order: { email: "no-name@example.com", order_items_attributes: [] } }
    post "/api/orders", params: payload, as: :json

    assert_response :unprocessable_entity
    body = JSON.parse(response.body)
    assert body['errors'].is_a?(Array)
  end
end

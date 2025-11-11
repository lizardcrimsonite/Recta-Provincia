class OrderItemSerializer
  def initialize(order_item)
    @order_item = order_item
  end

  def as_json(*)
    {
      id: @order_item.id,
      menu_item: {
        id: @order_item.menu_item.id,
        name: @order_item.menu_item.name
      },
      quantity: @order_item.quantity
    }
  end
end

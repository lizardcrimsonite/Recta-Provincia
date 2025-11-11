class OrderSerializer
  # Minimal, framework-independent serializer used as a scaffold for migration to a serializer gem.
  def initialize(order)
    @order = order
  end

  def as_json(*)
    {
      id: @order.id,
      name: @order.name,
      email: @order.email,
      created_at: @order.created_at,
      order_items: @order.order_items.map { |oi| OrderItemSerializer.new(oi).as_json }
    }
  end
end

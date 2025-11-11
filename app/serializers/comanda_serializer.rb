class ComandaSerializer
  def initialize(comanda)
    @comanda = comanda
  end

  def as_json(*)
    {
      id: @comanda.id,
      status: @comanda.status,
      created_at: @comanda.created_at,
      order: OrderSerializer.new(@comanda.order).as_json
    }
  end
end

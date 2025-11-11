class MenuItemSerializer
  def initialize(menu_item)
    @menu_item = menu_item
  end

  def as_json(*)
    {
      id: @menu_item.id,
      name: @menu_item.name,
      description: @menu_item.description,
      price: @menu_item.price,
      image_url: @menu_item.image_url
    }
  end
end

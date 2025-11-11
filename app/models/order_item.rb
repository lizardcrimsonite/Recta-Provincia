class OrderItem < ApplicationRecord
  belongs_to :customer_order
  belongs_to :menu_item

  validates :quantity, numericality: { only_integer: true, greater_than: 0 }

  after_create :update_order_total
  after_update :update_order_total
  after_destroy :update_order_total

  private

  def update_order_total
    customer_order.calculate_total
  end
end

class CustomerOrder < ApplicationRecord
  has_many :order_items, dependent: :destroy
  has_many :menu_items, through: :order_items

  validates :status, presence: true
  validates :total, numericality: { greater_than_or_equal_to: 0 }

  before_validation :set_default_status, on: :create

  def calculate_total
    total_value = order_items.includes(:menu_item).sum { |oi| oi.quantity * oi.menu_item.price }
    update_column(:total, total_value)
  end

  private

  def set_default_status
    self.status ||= 'pending'
  end
end

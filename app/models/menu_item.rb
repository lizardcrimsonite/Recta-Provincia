class MenuItem < ApplicationRecord
  has_many :order_items
  has_many :customer_orders, through: :order_items

  validates :name, presence: true
  validates :price, numericality: { greater_than_or_equal_to: 0 }
end

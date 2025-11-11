module Api
  class OrderItemsController < ApplicationController
    def create
      @order = CustomerOrder.find(params[:customer_order_id])
      @order_item = @order.order_items.build(order_item_params)

      if @order_item.save
        render json: @order_item, status: :created
      else
        render json: @order_item.errors, status: :unprocessable_entity
      end
    end

    def update
      @order_item = OrderItem.find(params[:id])
      if @order_item.update(order_item_params)
        render json: @order_item
      else
        render json: @order_item.errors, status: :unprocessable_entity
      end
    end

    def destroy
      @order_item = OrderItem.find(params[:id])
      @order_item.destroy
      head :no_content
    end

    private

    def order_item_params
      params.require(:order_item).permit(:menu_item_id, :quantity)
    end
  end
end

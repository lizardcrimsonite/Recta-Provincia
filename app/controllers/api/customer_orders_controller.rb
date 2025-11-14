module Api
  class CustomerOrdersController < ApplicationController
    before_action :authenticate_user! # ← usa JWT de Devise
    before_action :set_order, only: [:show, :update, :destroy]
    before_action :authenticate_admin!, only: [:destroy]

    def index
      @orders = CustomerOrder.includes(:order_items)
      render json: @orders.to_json(include: :order_items)
    end

    def show
      render json: @order.to_json(include: :order_items)
    end

    def update
      if @order.update(order_params)
        render json: @order, status: :ok
      else
        render json: @order.errors, status: :unprocessable_entity
      end
    end

    def destroy
      @order.destroy
      head :no_content
    end

    private

    def set_order
      @order = CustomerOrder.find(params[:id])
    end

    def order_params
      params.require(:customer_order).permit(:status)
    end

    # 🔐 ahora verificamos con Devise el rol del usuario autenticado
    def authenticate_admin!
      unless current_user&.admin?
        render json: { error: 'Acceso solo para administradores' }, status: :unauthorized
      end
    end
  end
end
User
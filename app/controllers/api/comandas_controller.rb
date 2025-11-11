module Api
  class ComandasController < ApplicationController
    def index
      comandas = Comanda.includes(order: :order_items).order(created_at: :desc)
      # Use the serializer scaffold to render a stable JSON shape. When migrating to a
      # serializer gem, replace this with the gem-specific rendering call.
      render json: comandas.map { |c| ComandaSerializer.new(c).as_json }
    end

    def update
      comanda = Comanda.find(params[:id])
      if comanda.update(status: params[:status])
        render json: { message: 'Estado actualizado' }
      else
        render json: { errors: comanda.errors.full_messages }, status: :unprocessable_entity
      end
    end
  end
end

module Api
  class MenuItemsController < ApplicationController
    def index
      menu_items = MenuItem.all
      render json: menu_items.map { |m| MenuItemSerializer.new(m).as_json }
    end

    def show
      @menu_item = MenuItem.find(params[:id])
      render json: @menu_item
    end

    def create
      @menu_item = MenuItem.new(menu_item_params)
      if @menu_item.save
        render json: @menu_item, status: :created
      else
        render json: @menu_item.errors, status: :unprocessable_entity
      end
    end

    def update
      @menu_item = MenuItem.find(params[:id])
      if @menu_item.update(menu_item_params)
        render json: @menu_item
      else
        render json: @menu_item.errors, status: :unprocessable_entity
      end
    end

    def destroy
      @menu_item = MenuItem.find(params[:id])
      @menu_item.destroy
      head :no_content
    end

    private

    def menu_item_params
      params.require(:menu_item).permit(:name, :description, :price, :image_url)
    end
  end
end

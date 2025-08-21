module Api
    module V1
      class ItemsController < ApplicationController
        before_action :authenticate!
        before_action :set_wishlist
        before_action :set_item, only: %i[show update destroy]
  
        def index
          render json: @wishlist.items.order(created_at: :desc)
        end
  
        def show
          render json: @item
        end
  
        def create
          item = @wishlist.items.new(item_params)
          if item.save
            render json: item, status: :created
          else
            render json: { errors: item.errors.full_messages }, status: :unprocessable_entity
          end
        end
  
        def update
          if @item.update(item_params)
            render json: @item
          else
            render json: { errors: @item.errors.full_messages }, status: :unprocessable_entity
          end
        end
  
        def destroy
          @item.destroy
          head :no_content
        end
  
        private
  
        def set_wishlist
          @wishlist = current_user.wishlists.find(params[:wishlist_id])
        end
  
        def set_item
          @item = @wishlist.items.find(params[:id])
        end
  
        def item_params
          params.require(:item).permit(:name, :price, :link, :purchased)
        end
      end
    end
  end
  
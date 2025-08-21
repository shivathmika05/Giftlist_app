module Api
    module V1
      class WishlistsController < ApplicationController
        before_action :authenticate!
        before_action :set_wishlist, only: %i[show update destroy]
  
        def index
          wishlists = current_user.wishlists.includes(:items).order(created_at: :desc)
          render json: wishlists.as_json(include: { items: { only: %i[id name price link purchased] } },
                                         only: %i[id title created_at updated_at])
        end
  
        def show
          render json: @wishlist.as_json(include: { items: { only: %i[id name price link purchased] } },
                                         only: %i[id title created_at updated_at])
        end
  
        def create
          wishlist = current_user.wishlists.new(wishlist_params)
          if wishlist.save
            render json: wishlist, status: :created
          else
            render json: { errors: wishlist.errors.full_messages }, status: :unprocessable_entity
          end
        end
  
        def update
          if @wishlist.update(wishlist_params)
            render json: @wishlist
          else
            render json: { errors: @wishlist.errors.full_messages }, status: :unprocessable_entity
          end
        end
  
        def destroy
          @wishlist.destroy
          head :no_content
        end
  
        private
  
        def set_wishlist
          @wishlist = current_user.wishlists.find(params[:id])
        end
  
        def wishlist_params
          params.require(:wishlist).permit(:title)
        end
      end
    end
  end
  
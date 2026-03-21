class ProductsController < ApplicationController
  def index
    @products = Product.all.order(created_at: :desc)
  end

  def show
    @product = Product.find(params[:id])
    @reviews = @product.reviews.includes(:user)
    @production_histories = @product.production_histories.order(made_on: :desc)
    @favorites_count = @product.favorites.count
    if user_signed_in?
      @is_favorited = @product.favorites.exists?(user: current_user)
      @already_reviewed = @product.reviews.exists?(user: current_user)
    end
  end
end

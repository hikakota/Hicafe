class FavoritesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_product

  def create
    @product.favorites.create!(user: current_user)
    redirect_to @product, notice: "お気に入りに追加しました"
  rescue ActiveRecord::RecordInvalid
    redirect_to @product, alert: "すでにお気に入りに追加済みです"
  end

  def destroy
    favorite = @product.favorites.find_by!(user: current_user)
    favorite.destroy!
    redirect_to @product, notice: "お気に入りを解除しました"
  end

  private

  def set_product
    @product = Product.find(params[:product_id])
  end
end

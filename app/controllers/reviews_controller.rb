class ReviewsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_product

  def create
    @review = @product.reviews.build(review_params)
    @review.user = current_user
    if @review.save
      redirect_to @product, notice: "レビューを投稿しました"
    else
      redirect_to @product, alert: @review.errors.full_messages.join(", ")
    end
  end

  def destroy
    @review = @product.reviews.find_by!(id: params[:id], user: current_user)
    @review.destroy!
    redirect_to @product, notice: "レビューを削除しました"
  end

  private

  def set_product
    @product = Product.find(params[:product_id])
  end

  def review_params
    params.require(:review).permit(:rank, :content)
  end
end

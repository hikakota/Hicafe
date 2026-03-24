class PagesController < ApplicationController
  def top
    @products = Product.all.order(created_at: :desc).limit(6)
    @active_campaign = VoteCampaign.active.first
  end
end

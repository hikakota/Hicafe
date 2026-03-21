class Product < ApplicationRecord
  has_many :production_histories, dependent: :nullify
  has_many :reviews, dependent: :destroy
  has_many :favorites, dependent: :destroy
  has_many :vote_campaign_products, dependent: :destroy
  has_many :vote_campaigns, through: :vote_campaign_products

  enum category: { cake: 0, cookie: 1, bread: 2, other: 3 }
  enum main_ingredient_season: { spring: "spring", summer: "summer", autumn: "autumn", winter: "winter" }

  validates :name, presence: true
  validates :category, presence: true
end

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

  def self.ransackable_attributes(auth_object = nil)
    %w[category cost created_at description expiry_info freezable id
       image_url ingredients main_ingredient_season memo name recipe updated_at]
  end

  def self.ransackable_associations(auth_object = nil)
    %w[favorites production_histories reviews vote_campaign_products vote_campaigns]
  end
end

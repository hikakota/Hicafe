class VoteCampaign < ApplicationRecord
  has_many :vote_campaign_products, dependent: :destroy
  has_many :products, through: :vote_campaign_products
  has_many :votes, dependent: :destroy

  validates :title, presence: true

  scope :active, -> { where(active: true) }
end

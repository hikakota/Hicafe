class VoteCampaignProduct < ApplicationRecord
  belongs_to :vote_campaign
  belongs_to :product

  validates :vote_campaign_id, uniqueness: { scope: :product_id }
end

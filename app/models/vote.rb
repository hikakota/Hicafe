class Vote < ApplicationRecord
  belongs_to :vote_campaign
  belongs_to :user, optional: true
  belongs_to :product, optional: true

  validates :user_id, uniqueness: { scope: :vote_campaign_id }, allow_nil: true
  validate :product_or_free_text

  private

  def product_or_free_text
    if product_id.blank? && free_text.blank?
      errors.add(:base, "商品を選択するか、自由記入してください")
    end
  end
end

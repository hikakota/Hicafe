class Review < ApplicationRecord
  belongs_to :user
  belongs_to :product

  validates :rank, presence: true, inclusion: { in: 1..5 }
  validates :content, length: { maximum: 300 }
  validates :user_id, uniqueness: { scope: :product_id }
end

class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :reviews, dependent: :destroy
  has_many :favorites, dependent: :destroy
  has_many :favorite_products, through: :favorites, source: :product
  has_many :votes, dependent: :nullify

  enum gender: { male: "male", female: "female", other: "other" }
  enum membership_rank: { normal: "normal", silver: "silver", gold: "gold" }

  validates :name, presence: true
end

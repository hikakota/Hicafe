class User < ApplicationRecord
  devise :omniauthable, omniauth_providers: [:google_oauth2]

  has_many :reviews, dependent: :destroy
  has_many :favorites, dependent: :destroy
  has_many :favorite_products, through: :favorites, source: :product
  has_many :votes, dependent: :nullify

  enum gender: { male: "male", female: "female", other: "other" }
  enum membership_rank: { normal: "normal", silver: "silver", gold: "gold" }

  def self.from_omniauth(auth)
    find_or_create_by(provider: auth.provider, uid: auth.uid) do |user|
      user.email = auth.info.email
      user.name  = auth.info.name
      user.password = Devise.friendly_token[0, 20]
    end
  end

  validates :name, presence: true

  def self.ransackable_attributes(auth_object = nil)
    %w[age created_at email gender id membership_rank name updated_at]
  end

  def self.ransackable_associations(auth_object = nil)
    %w[favorites reviews votes]
  end
end

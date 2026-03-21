class ProductionHistory < ApplicationRecord
  belongs_to :product, optional: true

  validates :made_on, presence: true
end

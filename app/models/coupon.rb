class Coupon < ApplicationRecord
  has_many :users

  validates :code, presence: true, uniqueness: true
  validates :name, presence: true

  scope :active, -> { where(active: true) }
end

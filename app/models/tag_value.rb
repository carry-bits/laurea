class TagValue < ApplicationRecord
  validates :value, presence: true
  normalizes :value, with: ->(value) { value.strip.downcase }

  has_many :tags
end

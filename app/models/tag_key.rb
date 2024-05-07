class TagKey < ApplicationRecord
  validates :key, presence: true
  normalizes :key, with: ->(key) { key.strip.downcase }

  has_many :tags
end

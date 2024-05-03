class Tag < ApplicationRecord
  normalizes :key, with: ->(key) { key.strip.downcase }
  normalizes :value, with: ->(value) { value.strip.downcase }

  validates :key, :value, presence: true
  belongs_to :taggable, polymorphic: true
end

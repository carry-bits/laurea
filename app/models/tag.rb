class Tag < ApplicationRecord
  validates :key, :value, presence: true

  normalizes :value, with: ->(value) { value.strip.downcase }
  normalizes :key, with: ->(key) { key.strip.downcase }

  belongs_to :taggable, polymorphic: true
  belongs_to :tag_key, optional: true
  belongs_to :tag_value, optional: true
end

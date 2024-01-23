class Tag < ApplicationRecord
  validates :key, presence: true
  validates :value, presence: true
  belongs_to :taggable, polymorphic: true
end

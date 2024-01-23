class Tag < ApplicationRecord
  validates :key, :value, presence: true
  belongs_to :taggable, polymorphic: true
end

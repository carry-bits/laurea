class TagKey < ApplicationRecord
  validates :key, presence: true

  has_many :tags
end

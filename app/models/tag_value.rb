class TagValue < ApplicationRecord
  validates :value, presence: true

  has_many :tags
end

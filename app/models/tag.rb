class Tag < ApplicationRecord
  validates :tag_key, :tag_value, presence: true

  belongs_to :taggable, polymorphic: true
  belongs_to :tag_key
  belongs_to :tag_value
end

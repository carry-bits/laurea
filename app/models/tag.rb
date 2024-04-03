class Tag < ApplicationRecord
  belongs_to :taggable, polymorphic: true
  belongs_to :tag_key
  belongs_to :tag_value
end

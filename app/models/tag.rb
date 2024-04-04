class Tag < ApplicationRecord
  belongs_to :taggable, polymorphic: true
  belongs_to :tag_key
  belongs_to :tag_value

  accepts_nested_attributes_for :tag_key
  accepts_nested_attributes_for :tag_value
end

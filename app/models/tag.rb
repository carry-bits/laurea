class Tag < ApplicationRecord
  validates :tag_key, :tag_value, presence: true
  belongs_to :taggable, polymorphic: true
  belongs_to :tag_key, autosave: true
  belongs_to :tag_value, autosave: true

  accepts_nested_attributes_for :tag_key, :tag_value
  validates_associated :tag_key, :tag_value

  private

  def autosave_associated_records_for_tag_key
    self.tag_key = TagKey.find_or_create_by(key: tag_key.key)
  end

  def autosave_associated_records_for_tag_value
    self.tag_value = TagValue.find_or_create_by(value: tag_value.value)
  end
end

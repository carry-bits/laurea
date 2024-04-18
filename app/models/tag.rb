class Tag < ApplicationRecord
  before_validation :normalize_attributes

  validates :key, :value, presence: true

  belongs_to :taggable, polymorphic: true

  private

  def normalize_attributes
    self.key = key.downcase if key.present?
    self.value = value.downcase if value.present?
  end
end

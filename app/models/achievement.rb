class Achievement < ApplicationRecord
  validates :type, :name, :description, presence: true
  validates :score, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :level, presence: true, numericality: { only_integer: true, greater_than: 0 }
  validates :level, uniqueness: { scope: :type }
end

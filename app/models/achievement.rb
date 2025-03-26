class Achievement < ApplicationRecord
  validates :type, :name, :description, presence: true
  validates :score, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :level, presence: true, numericality: { only_integer: true, greater_than: 0 }
  validates :level, uniqueness: { scope: :type }

  has_one_attached :badge_image
  has_many :user_achievements
  has_many :users, through: :user_achievements
end

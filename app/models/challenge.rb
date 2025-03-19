class Challenge < ApplicationRecord
  belongs_to :user
  has_one :progress, class_name: "ChallengeProgress"

  scope :daily, -> { where(date: Date.today) }
  
  validates :date, :goal, presence: true
end
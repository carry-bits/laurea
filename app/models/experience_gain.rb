class ExperienceGain < ApplicationRecord
  belongs_to :user
  belongs_to :submission

  validates :value, :first_time, :duration, presence: true
end

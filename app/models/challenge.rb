class Challenge < ApplicationRecord
  belongs_to :user
  has_one :progress, class_name: "ChallengeProgress"

  validates :date, :goal, presence: true

  scope :daily, -> { where(date: Date.today.in_time_zone) }

  enum subject: {
    art: 0,
    biology: 1,
    chemistry: 2,
    english: 3,
    geography: 4,
    history: 5,
    literature: 6,
    math: 7,
    philosophy: 8,
    physics: 9,
    portuguese: 10,
    sociology: 11,
    spanish: 12
  }
  
  def completed?
    self.progress.done.to_i >= self.goal
  end

  def progress_percentage
    100 * progress.done / goal
  end
end

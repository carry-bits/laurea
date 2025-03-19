class Challenge < ApplicationRecord
  belongs_to :user
  has_one :progress, class_name: "ChallengeProgress"

  scope :daily, -> { where(date: Date.today) }

  validates :date, :goal, presence: true

  def completed?
    challenge_progress = ChallengeProgress.find_by(challenge_id: self.id)

    challenge_progress.done == self.goal
  end
end

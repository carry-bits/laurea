class Challenge < ApplicationRecord
  belongs_to :user
  has_one :progress, class_name: "ChallengeProgress"

  validates :date, :goal, presence: true

  scope :daily, -> { where(date: Date.today) }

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
    challenge_progress = ChallengeProgress.find_by(challenge_id: self.id)

    challenge_progress&.done.to_i >= self.goal
  end
end

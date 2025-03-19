class Challenge < ApplicationRecord
  belongs_to :user
  has_one :progress, class_name: "ChallengeProgress"

  scope :daily, -> { where(date: Date.today) }

  validates :date, :goal, presence: true
  validates :min_acceptance_rate, :max_acceptance_rate, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 100 }, allow_nil: true
  validate :max_greater_than_min


  def completed?
    challenge_progress = ChallengeProgress.find_by(challenge_id: self.id)

    challenge_progress.done == self.goal
  end

  private

  def max_greater_than_min
    if min_acceptance_rate.present? && max_acceptance_rate.present? && max_acceptance_rate <= min_acceptance_rate
      errors.add(:max_acceptance_rate, :max_greater_than_min)
    end
  end
end

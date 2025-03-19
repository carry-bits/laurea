class ChallengeProgress < ApplicationRecord
  belongs_to :challenge
  has_one :user, through: :challenge
end


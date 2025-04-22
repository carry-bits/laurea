class ChallengeProgress < ApplicationRecord
  belongs_to :challenge, dependent: :destroy
  has_one :user, through: :challenge
end

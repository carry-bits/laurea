class ChallengeProgress < ApplicationRecord
  belongs_to :challenge, dependent: :destroy
  has_one :user, through: :challenge

  # after_save :check_user_rewards

  # private

  # def check_user_rewards
  #   DailyChallengeCompletionJob.perform_later(challenge.user_id)
  # end
end

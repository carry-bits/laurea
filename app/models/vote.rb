class Vote < ApplicationRecord
  belongs_to :user
  belongs_to :solution

  enum action: { downvote: -1, upvote: 1 }

  validates :action, presence: true
  validates :user_id, uniqueness: { scope: :solution_id }
end

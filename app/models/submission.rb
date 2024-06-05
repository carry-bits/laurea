class Submission < ApplicationRecord
  validates :choices, presence: true

  belongs_to :question
  belongs_to :user

  has_and_belongs_to_many :choices

  def correct?
    choices.where(score: 1).any?
  end
end

class Submission < ApplicationRecord
  belongs_to :question
  belongs_to :user

  has_many :choices, dependent: :destroy
end

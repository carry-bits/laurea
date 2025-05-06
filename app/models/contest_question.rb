class ContestQuestion < ApplicationRecord
  belongs_to :contest
  belongs_to :question

  validates :question_id, uniqueness: { scope: :contest_id }
end

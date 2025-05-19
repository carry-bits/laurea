class Contest < ApplicationRecord
  has_many :contest_questions, dependent: :destroy
  has_many :questions, through: :contest_questions
  has_many :tags, as: :taggable, dependent: :destroy
end

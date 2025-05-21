class Contest < ApplicationRecord
  has_many :contest_questions, dependent: :destroy
  has_many :questions, through: :contest_questions
  has_many :tags, as: :taggable, dependent: :destroy

    scope :default, -> { where(date: Date.current) }
    scope :custom, -> { where(date: Date.current) }
end

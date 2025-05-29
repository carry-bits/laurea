class Contest < ApplicationRecord
  belongs_to :user, optional: true
  has_many :contest_questions, dependent: :destroy
  has_many :questions, through: :contest_questions
  has_many :tags, as: :taggable, dependent: :destroy

  def first_question
    @first_question = self.contest_questions.find_by(order: 1)
  end

  def size
    contest_questions.count
  end
end

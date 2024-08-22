module Favoritable
  extend ActiveSupport::Concern

  included do
    has_many :favorite_questions, dependent: :destroy
    has_many :favorited_questions, -> { distinct }, through: :favorite_questions, source: :question
  end

  def favorite_question(question)
    favorited_questions << question unless favorited?(question)
  end

  def unfavorite_question(question)
    favorited_questions.delete(question)
  end

  def favorited?(question)
    favorited_questions.include?(question)
  end
end

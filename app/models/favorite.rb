class Favorite < ApplicationRecord
  belongs_to :user
  belongs_to :favoritable, polymorphic: true

  validates :user_id, uniqueness: { scope: [ :favoritable_type, :favoritable_id ] }

  def favorite_question(question)
    favorites.create(favoritable: question) unless favorited?(question)
  end

  def unfavorite_question(question)
    favorited_questions.delete(question)
  end

  def favorited?(question)
    favorited_questions.find_by(id: question.id).present?
  end
end

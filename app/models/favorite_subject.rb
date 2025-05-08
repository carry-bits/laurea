class FavoriteSubject < ApplicationRecord
  has_and_belongs_to_many :users

  def icon
    UsersFavoriteSubjects::SUBJECTS.icon_for(name)
  end
end

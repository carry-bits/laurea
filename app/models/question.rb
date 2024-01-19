class Question < ApplicationRecord
  has_rich_text :content

  validates :content, presence: true

  has_many :tags, as: :taggable
end

class Question < ApplicationRecord
  has_rich_text :content
  has_many :tags, as: :taggable
  validates :content, presence: true
end

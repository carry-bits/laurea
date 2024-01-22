class Question < ApplicationRecord
  validates :content, presence: true
  has_rich_text :content
  has_many :tags, as: :taggable
  has_many :choices, dependent: :destroy
end

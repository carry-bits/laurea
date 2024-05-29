class Question < ApplicationRecord
  validates :content, :title, presence: true

  has_rich_text :content

  has_many :tags, as: :taggable, dependent: :destroy
  has_many :choices, dependent: :destroy
  has_many :submissions, dependent: :destroy
end

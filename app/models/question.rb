class Question < ApplicationRecord
  validates :title, presence: true

  has_rich_text :content

  has_many :tags, as: :taggable, dependent: :destroy
  has_many :tag_keys, through: :tags
  has_many :tag_values, through: :tags
  has_many :choices, dependent: :destroy
  has_many :submissions, dependent: :destroy
end

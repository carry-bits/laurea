class Choice < ApplicationRecord
  validates :content, :score, presence: true

  has_rich_text :content
  has_and_belongs_to_many :submissions

  belongs_to :question
end

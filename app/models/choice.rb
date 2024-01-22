class Choice < ApplicationRecord
  validates :content, presence: true
  has_rich_text :content
  belongs_to :question
end

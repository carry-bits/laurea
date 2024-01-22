class Choice < ApplicationRecord
  has_rich_text :content
  belongs_to :question

  validates :content, presence: true
end

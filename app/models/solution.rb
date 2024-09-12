class Solution < ApplicationRecord
  validates :content, :title, presence: true

  belongs_to :user
  belongs_to :question

  has_rich_text :content
end

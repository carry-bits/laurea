class Solution < ApplicationRecord
  validates :content, :title, presence: true
  validates_length_of :title, maximum: 255

  belongs_to :user
  belongs_to :question

  has_rich_text :content
end

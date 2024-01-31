class Choice < ApplicationRecord
  validates :content, :score, presence: true
  has_rich_text :content
  belongs_to :question

  def correct?
    score > 0
  end
end

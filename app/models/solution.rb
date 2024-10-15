class Solution < ApplicationRecord
  validates :content, :title, presence: true
  validates_length_of :title, maximum: 255

  belongs_to :user
  belongs_to :question

  has_many :votes, dependent: :destroy
  has_rich_text :content

  scope :upvotes, -> { where(action: :upvote) }
  scope :downvotes, -> { where(action: :downvote) }

  def upvotes
    upvotes.count
  end

  def downvotes
   downvotes.count
  end
end

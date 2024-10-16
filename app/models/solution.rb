class Solution < ApplicationRecord
  validates :content, :title, presence: true
  validates_length_of :title, maximum: 255

  belongs_to :user
  belongs_to :question

  has_many :votes, dependent: :destroy
  has_rich_text :content



  def upvotes
    self.votes.where(action: :upvote).count
  end

  def downvotes
    self.votes.where(action: :downvote).count
  end
end

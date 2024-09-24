class Solution < ApplicationRecord
  validates :content, :title, presence: true
  validates_length_of :title, maximum: 255

  belongs_to :user
  belongs_to :question

  has_rich_text :content

  def question_answered?
    question.submissions.where(user_id: current_user.id).count >= 1
  end
end

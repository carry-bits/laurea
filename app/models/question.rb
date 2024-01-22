class Question < ApplicationRecord
  validates :content, presence: true
  has_rich_text :content
  has_many :tags, as: :taggable
  has_many :choices, dependent: :destroy
  before_destroy :destroy_associated_tags

  private

  def destroy_associated_tags
    tags.destroy_all
  end
end

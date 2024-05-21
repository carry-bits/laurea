class Question < ApplicationRecord
  # include Litesearch::Model

  # litesearch do |schema|
  #   schema.field :title
  #   schema.tokenizer :porter
  # end

  validates :title, presence: true

  has_rich_text :content

  has_many :tags, as: :taggable, dependent: :destroy
  has_many :choices, dependent: :destroy
  has_many :submissions, dependent: :destroy

  def searchable_content
    content.body.to_plain_text
  end
end

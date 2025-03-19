class Challenge < ApplicationRecord
  belongs_to :user
  
  validates :date, :subject, presence: true
end

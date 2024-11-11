class ExperienceGain < ApplicationRecord
  belongs_to :user
  belongs_to :submission, optional: true
  after_create :update_user_total_experience

  validates :value, :first_time, :duration, presence: true

  private

  def update_user_total_experience
    user.increment!(:total_experience, self.value)
  end
end

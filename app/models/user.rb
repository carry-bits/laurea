class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :recoverable, :rememberable, :validatable,
         :trackable, :timeoutable, :confirmable, :lockable

  validates :full_name, presence: true

  has_many :submissions, dependent: :destroy

  def admin?
    email.include?('@carrybits.com')
  end
end


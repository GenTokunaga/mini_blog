class Post < ApplicationRecord
  belongs_to :user
  has_many :likes, dependent: :destroy
  has_many :liked_users, through: :likes, source: :user

  validates :content, presence: true, length: { maximum: 140 }

  scope :recent, -> { order(created_at: :desc) }
  scope :by_following_users_of, ->(user) {
    where(user_id: user.following_users.select(:id))
  }

  def liked_by(user)
    likes.find_by(user: user)
  end
end

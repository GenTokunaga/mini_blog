class Post < ApplicationRecord
  belongs_to :user

  validates :content, presence: true, length: { maximum: 140 }

  scope :recent, -> { order(created_at: :desc) }
  scope :by_following_users_of, ->(user) {
    where(user_id: user.following_users.select(:id))
  }
end

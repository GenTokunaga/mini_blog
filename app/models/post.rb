class Post < ApplicationRecord
  belongs_to :user
  
  validates :content, presence: true, length: { maximum: 140 }

  scope :recent, -> { order(created_at: :desc) }
  scope :by_followings_of, ->(user) {
    where(user_id: user.followings.select(:id))
  }
end

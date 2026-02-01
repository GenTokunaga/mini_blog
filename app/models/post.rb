class Post < ApplicationRecord
  belongs_to :user
  has_many :likes, dependent: :destroy
  has_many :liked_users, through: :likes, source: :user
  has_many :comments, dependent: :destroy
  has_one_attached :image do |a|
    a.variant :thumb, resize_to_limit: [200, 200], preprocessed: true
  end

  validates :content, presence: true, length: { maximum: 140 }

  scope :recent, -> { order(created_at: :desc) }
  scope :by_following_users, ->(user) {
    where(user_id: user.following_users.select(:id))
  }

  def liked_by(user)
    likes.find { |l| l.user_id == user.id }
  end
end

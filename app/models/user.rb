class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :trackable, :validatable

  has_many :posts, dependent: :destroy
  has_many :active_follows, class_name: "Follow", foreign_key: :follower_id, dependent: :destroy
  has_many :followings, through: :active_follows, source: :followed
  has_many :passive_follows, class_name: "Follow", foreign_key: :followed_id, dependent: :destroy
  has_many :followers, through: :passive_follows, source: :follower

  validates :name, presence: true, format: { with: /\A[a-zA-Z]+\z/ }, length: { maximum: 20 }
  validates :email, presence: true
  validates :password, presence: true
  validates :profile, length: { maximum: 200 }

  def post(content)
    posts.create!(content: content)
  end

  def follow(user)
    return false if user == self
    active_follows.find_or_create_by!(followed: user)
  end

  def unfollow(user)
    active_follows.find_by!(followed: user.id)&.destroy
  end

  def following?(user)
    followings.exists?(user.id)
  end
end

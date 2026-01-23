class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :trackable, :validatable

  has_many :posts, dependent: :destroy
  has_many :likes, dependent: :destroy
  has_many :following_relationships, class_name: 'Follow', foreign_key: :follower_id, inverse_of: :follower, dependent: :destroy
  has_many :following_users, through: :following_relationships, source: :followed
  has_many :follower_relationships, class_name: 'Follow', foreign_key: :followed_id, inverse_of: :followed, dependent: :destroy
  has_many :follower_users, through: :follower_relationships, source: :follower

  validates :name, presence: true, format: { with: /\A[a-zA-Z]+\z/ }, length: { maximum: 20 }
  validates :email, presence: true
  validates :password, presence: true
  validates :profile, length: { maximum: 200 }

  def post(content)
    posts.create!(content: content)
  end

  def follow(user)
    return false if user == self

    following_relationships.find_or_create_by!(followed: user)
  end

  def unfollow(user)
    following_relationships.find_by!(followed: user.id)&.destroy
  end

  def following?(user)
    following_users.exists?(user.id)
  end
end

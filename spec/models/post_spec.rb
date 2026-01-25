require 'rails_helper'

RSpec.describe Post, type: :model do
  context '[正常系]Postが作成されること' do
    it 'contentが140文字' do
      user = FactoryBot.create(:user)
      post = Post.new(
        content: '12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890',
        user: user
      )
      expect(post).to be_valid
    end
  end

  context '[正常系]scopeの確認' do
    it 'recent 作成日時の降順で並ぶこと' do
      older = FactoryBot.create(:post, created_at: 2.days.ago)
      newer = FactoryBot.create(:post, created_at: 1.day.ago)

      expect(Post.recent).to eq([newer, older])
    end

    it 'by_following_users フォローしているユーザーの投稿のみ取得できること' do
      follower = FactoryBot.create(:user)
      followed = FactoryBot.create(:user)
      followed_dummy = FactoryBot.create(:user)
      FactoryBot.create(:follow, follower: follower, followed: followed)
      followed_post = FactoryBot.create(:post, user: followed)
      followed_dummy_post = FactoryBot.create(:post, user: followed_dummy)

      result = Post.by_following_users(follower)

      expect(result).to include(followed_post)
      expect(result).not_to include(followed_dummy_post)
    end
  end

  context '[正常系]インスタンス関数の確認' do
    it 'liked_by Postにlikeしたユーザーのみlikeのオブジェクトが取得できること' do
      post = FactoryBot.create(:post)
      user = FactoryBot.create(:user)
      user_dummy = FactoryBot.create(:user)
      like = FactoryBot.create(:like, post: post, user: user)

      result = post.liked_by(user)
      result_dummy = post.liked_by(user_dummy)

      expect(result).to eq(like)
      expect(result_dummy).to be_nil
    end
  end

  context '[異常系]varidate' do
    it 'contentが空の場合' do
      user = FactoryBot.create(:user)
      post = Post.new(
        content: '',
        user: user
      )
      expect(post).not_to be_valid
    end

    it 'contentが140文字を超える場合' do
      user = FactoryBot.create(:user)
      post = Post.new(
        content: '123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901',
        user: user
      )
      expect(post).not_to be_valid
    end
  end
end

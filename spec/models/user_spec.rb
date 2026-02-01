require 'rails_helper'

RSpec.describe User, type: :model do
  context '[正常系]Userが作成されること' do
    it 'name email password の必須項目のみが設定されている場合' do
      user = User.new(
        name: 'azAZ',
        email: 'test@co.jp',
        password: '123456'
      )
      expect(user).to be_valid
    end

    it '必須項目が設定/nameが20文字/profileが200文字の場合' do
      user = User.new(
        name: 'abcdefghijklmnopqrst',
        email: 'test@co.jp',
        password: '123456',
        profile: '12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890'
      )
      expect(user).to be_valid
    end
  end

  context '[正常系]インスタンス関数の確認' do
    it 'follow ユーザーが自身と異なるユーザーをフォローできること' do
      follower = FactoryBot.create(:user, id: 1)
      followed = FactoryBot.create(:user, id: 2)

      result_relationships = follower.follow(followed)

      expect(result_relationships.follower_id).to eq(1)
      expect(result_relationships.followed_id).to eq(2)
    end

    it 'follow ユーザーが自分自身をフォローしようとした場合falseになること' do
      follower = FactoryBot.create(:user)

      result_relationships = follower.follow(follower)

      expect(result_relationships).to eq(false)
    end

    it 'unfollow ユーザーのフォローが解除されること' do
      follower = FactoryBot.create(:user, id: 1)
      followed = FactoryBot.create(:user, id: 2)
      followed_dummy = FactoryBot.create(:user, id: 3)
      FactoryBot.create(:follow, follower: follower, followed: followed)
      FactoryBot.create(:follow, follower: follower, followed: followed_dummy)

      remove_relationships = follower.unfollow(followed)
      result_relationships = Follow.first

      expect(remove_relationships.follower_id).to eq(1)
      expect(remove_relationships.followed_id).to eq(2)
      expect(result_relationships.follower_id).to eq(1)
      expect(result_relationships.followed_id).to eq(3)
    end

    it 'unfollow 存在しないフォローを解除しようとしたときnilになること' do
      follower = FactoryBot.create(:user, id: 1)
      followed = FactoryBot.create(:user, id: 2)
      followed_dummy = FactoryBot.create(:user, id: 3)
      FactoryBot.create(:follow, follower: follower, followed: followed)

      result = follower.unfollow(followed_dummy)

      expect(result).to be_nil
    end

    it 'following? フォローしている場合true/フォローしていない場合falseになること' do
      follower = FactoryBot.create(:user, id: 1)
      followed = FactoryBot.create(:user, id: 2)
      followed_dummy = FactoryBot.create(:user, id: 3)
      FactoryBot.create(:follow, follower: follower, followed: followed)

      result_true = follower.following?(followed)
      result_false = follower.following?(followed_dummy)

      expect(result_true).to be true
      expect(result_false).to be false
    end
  end

  context '[異常系]varidate' do
    it 'nameが空の場合' do
      user = User.new(
        name: '',
        email: 'test@co.jp',
        password: '123456'
      )
      expect(user).not_to be_valid
    end

    it 'nameにアルファベット以外の文字が含まれている場合' do
      user = User.new(
        name: 'abc123',
        email: 'test@co.jp',
        password: '123456'
      )
      expect(user).not_to be_valid
    end

    it 'nameに半角スペースが含まれている場合' do
      user = User.new(
        name: 'ab cd',
        email: 'test@co.jp',
        password: '123456'
      )
      expect(user).not_to be_valid
    end

    it 'nameが20文字を超える場合' do
      user = User.new(
        name: 'abcdefghijklmnopqrstu',
        email: 'test@co.jp',
        password: '123456'
      )
      expect(user).not_to be_valid
    end

    it 'emailが空の場合' do
      user = User.new(
        name: 'azAZ',
        email: '',
        password: '123456'
      )
      expect(user).not_to be_valid
    end

    it 'passwordが空の場合' do
      user = User.new(
        name: 'azAZ',
        email: 'test@co.jp',
        password: ''
      )
      expect(user).not_to be_valid
    end

    it 'profileが200文字を超える場合' do
      user = User.new(
        name: 'azAZ',
        email: 'test@co.jp',
        password: '123456',
        profile: '123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901'
      )
      expect(user).not_to be_valid
    end
  end
end

require 'rails_helper'

RSpec.describe Follow, type: :model do
  context '[正常系]Followが作成されること' do
    it 'Followが正常に作成されること' do
      follow = Follow.new(
        follower: FactoryBot.create(:user),
        followed: FactoryBot.create(:user)
      )

      expect(follow).to be_valid
    end
  end

  context '[異常系]varidate' do
    it '同一のfollower_id followed_idの組み合わせのレコードが登録される時、Followオブジェクトが作成されないこと' do
      follower = FactoryBot.create(:user)
      followed = FactoryBot.create(:user)

      FactoryBot.create(:follow, follower: follower, followed: followed)
      follow = Follow.new(follower: follower, followed: followed)

      expect(follow).not_to be_valid
    end
  end
end

require 'rails_helper'

RSpec.describe Like, type: :model do
  context '[正常系]Likeが作成されること' do
    it 'Likeが正常に作成された時、カウンターキャッシュがカウントされること' do
      like = Like.new(
        user: FactoryBot.create(:user),
        post: FactoryBot.create(:post)
      )
      like.save!

      expect(like).to be_valid
      expect(Post.first.likes_count).to eq(1)
    end
  end

  context '[異常系]varidate' do
    it '同一のuser_id post_idの組み合わせのレコードが登録される時、Likeオブジェクトが作成されないこと' do
      user = FactoryBot.create(:user, id: 1)
      post = FactoryBot.create(:post, id: 2)

      FactoryBot.create(:like, user: user, post: post)
      like = Like.new(user: user, post: post)

      expect(like).not_to be_valid
    end
  end
end

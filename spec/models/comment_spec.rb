require 'rails_helper'

RSpec.describe Comment, type: :model do
  context '[正常系]Commentが作成されること' do
    it 'content140文字でCommentが作成されること' do
      comment = Comment.new(
        post: FactoryBot.create(:post),
        user: FactoryBot.create(:user),
        content: '12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890'
      )
      expect(comment).to be_valid
    end
  end

  context '[正常系]scopeの確認' do
    it 'recent 作成日時の降順で並ぶこと' do
      older = FactoryBot.create(:comment, created_at: 2.days.ago)
      newer = FactoryBot.create(:comment, created_at: 1.day.ago)

      expect(Comment.recent).to eq([newer, older])
    end
  end

  context '[異常系]varidate' do
    it 'contentが空の場合、Commentが作成されないこと' do
      comment = Comment.new(
        post: FactoryBot.create(:post),
        user: FactoryBot.create(:user),
        content: ''
      )
      expect(comment).not_to be_valid
    end

    it 'contentが140文字を超える場合、Commentが作成されないこと' do
      comment = Comment.new(
        post: FactoryBot.create(:post),
        user: FactoryBot.create(:user),
        content: '123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901'
      )
      expect(comment).not_to be_valid
    end
  end
end

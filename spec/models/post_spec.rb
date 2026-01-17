require "rails_helper"

RSpec.describe Post, type: :model do
  let(:user) { FactoryBot.create(:user) }

  context "[正常系]Postが作成されること" do
    it "contentが140文字" do
      post = Post.new(
        content: "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890",
        user: user
      )
      expect(post).to be_valid
    end
  end

  context "[異常系]Postが作成されないこと" do
    it "contentが空の場合" do
      post = Post.new(
        content: "", 
        user: user
      )
      expect(post).not_to be_valid
    end

    it "contentが140文字を超える場合" do
      post = Post.new(
        content: "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901",
        user: user
      )
      expect(post).not_to be_valid
    end
  end
end
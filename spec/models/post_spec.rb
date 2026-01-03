require "rails_helper"

RSpec.describe Post, type: :model do
  it "[正常系]content=140文字で登録" do
    post = Post.new(content: "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890")
    expect(post).to be_valid
  end

  it "[異常系]content=空だとエラー" do
    post = Post.new(content: "")
    expect(post).not_to be_valid
    expect(post.errors[:content]).to include("入力してください")
  end

  it "[異常系]content=141文字以上でエラー" do
    post = Post.new(content: "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901")
    expect(post).not_to be_valid
    expect(post.errors[:content]).to include("140文字以内で入力してください")
  end
end
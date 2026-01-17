require 'rails_helper'

RSpec.describe User, type: :model do
  context "[正常系]Userが作成されること" do
    it "name email password の必須項目のみが設定されている場合" do
      user = User.new(
        name: "azAZ", 
        email: "test@co.jp", 
        password: "123456"
      )
      expect(user).to be_valid
    end

    it "必須項目が設定/nameが20文字/profileが200文字の場合" do
      user = User.new(
        name: "abcdefghijklmnopqrst",
        email: "test@co.jp",
        password: "123456",
        profile: "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890"
      )
      expect(user).to be_valid
    end
  end

  context "[異常系]Userが作成されないこと" do
    it "nameが空の場合" do
      user = User.new(
        name: "", 
        email: "test@co.jp", 
        password: "123456"
      )
      expect(user).not_to be_valid
    end

    it "nameにアルファベット以外の文字が含まれている場合" do
      user = User.new(
        name: "abc123",
        email: "test@co.jp", 
        password: "123456"
      )
      expect(user).not_to be_valid
    end

    it "nameに半角スペースが含まれている場合" do
      user = User.new(
        name: "ab cd",
        email: "test@co.jp", 
        password: "123456"
      )
      expect(user).not_to be_valid
    end

    it "nameが20文字を超える場合" do
      user = User.new(
        name: "abcdefghijklmnopqrstu",
        email: "test@co.jp", 
        password: "123456"
      )
      expect(user).not_to be_valid
    end

    it "emailが空の場合" do
      user = User.new(
        name: "azAZ", 
        email: "", 
        password: "123456"
      )
      expect(user).not_to be_valid
    end

    it "passwordが空の場合" do
      user = User.new(
        name: "azAZ", 
        email: "test@co.jp", 
        password: ""
      )
      expect(user).not_to be_valid
    end
    
    it "profileが200文字を超える場合" do
      user = User.new(
        name: "azAZ",
        email: "test@co.jp",
        password: "123456",
        profile: "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901"
      )
      expect(user).not_to be_valid
    end
  end
end

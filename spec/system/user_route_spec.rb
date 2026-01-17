require 'rails_helper'

RSpec.describe "user route", type: :system do
  before do
    driven_by(:rack_test)
  end

  context "users_sign_up" do
    it "アカウント登録" do
      visit "/users/sign_up"
      expect(page).to have_text("新規アカウント登録")
      expect(page).to have_text("ログイン")
      expect(page).to have_text("ユーザー名")
      expect(page).to have_text("プロフィール")
      expect(page).to have_text("ブログURL")
      expect(page).to have_text("メールアドレス")
      expect(page).to have_text("パスワード")
      expect(page).to have_text("パスワード(確認用)")
      expect(page).to have_text("アカウント登録")

      fill_in 'user_name', with: 'TestForLogin'
      fill_in 'user_profile', with: 'プロフィール'
      fill_in 'user_blog_url', with: 'https://testforlogin'
      fill_in 'user_email', with: 'test@co.jp'
      fill_in 'user_password', with: '123456'
      fill_in 'user_password_confirmation', with: '123456'
      click_button 'アカウント登録'

      expect(page).to have_text("全体タイムライン")
      expect(page).to have_text("プロフィール")
      expect(page).to have_text("ログアウト")
      expect(page).to have_text("新規投稿")
    end
  end
end

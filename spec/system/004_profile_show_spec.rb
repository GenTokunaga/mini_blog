require 'rails_helper'

RSpec.describe '004_profile_show_spec', type: :system do
  before do
    driven_by(:rack_test)
  end

  it 'アカウント登録を行い投稿したユーザーのプロフィールが表示できること' do
    # アカウント登録
    visit '/users/sign_up'
    fill_in 'user_name', with: 'ShowProfile'
    fill_in 'user_profile', with: 'ShowProfileのプロフィール'
    fill_in 'user_blog_url', with: 'https://testforlogin'
    fill_in 'user_email', with: 'test@co.jp'
    fill_in 'user_password', with: '123456'
    fill_in 'user_password_confirmation', with: '123456'
    click_button 'アカウント登録'

    # 全体タイムライン画面に遷移
    expect(page).to have_current_path('/')

    # 新規登録画面へ遷移
    click_link '新規投稿'

    # 投稿
    expect(page).to have_current_path('/posts/new')
    fill_in 'post[content]', with: 'プロフィール表示確認のための投稿'
    click_button '投稿'

    # 全体タイムライン画面に遷移
    expect(page).to have_current_path('/')

    # 右上のプロフィールリンクからプロフィール画面に遷移
    click_link 'プロフィール'

    # プロフィール画面の妥当性確認
    expect(page).to have_current_path(%r{\A/users/\d+\z})
    expect(page).to have_content('ユーザープロフィール')
    expect(page).to have_content('ユーザー名')
    expect(page).to have_content('ShowProfile')
    expect(page).to have_content('プロフィール')
    expect(page).to have_content('ShowProfileのプロフィール')
    expect(page).to have_content('ブログURL')
    expect(page).to have_content('https://testforlogin')
    expect(page).to have_link('戻る')

    # 全体タイムライン画面へ
    click_link '戻る'

    # 投稿されたユーザー名リンクからプロフィール画面へ遷移
    click_link 'ShowProfile'

    # プロフィール画面の妥当性確認
    expect(page).to have_current_path(%r{\A/users/\d+\z})
    expect(page).to have_content('ユーザープロフィール')
    expect(page).to have_content('ユーザー名')
    expect(page).to have_content('ShowProfile')
    expect(page).to have_content('プロフィール')
    expect(page).to have_content('ShowProfileのプロフィール')
    expect(page).to have_content('ブログURL')
    expect(page).to have_content('https://testforlogin')
    expect(page).to have_link('戻る')
  end
end

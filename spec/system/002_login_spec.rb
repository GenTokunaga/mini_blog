require 'rails_helper'

RSpec.describe '002_login_spec', type: :system do
  before do
    driven_by(:rack_test)
  end

  it 'アカウント登録を行い投稿、ログアウト、ログインできること' do
    # アカウント登録
    visit '/users/sign_up'
    fill_in 'user_name', with: 'TestForLogin'
    fill_in 'user_profile', with: 'TestForLoginのプロフィール'
    fill_in 'user_blog_url', with: 'https://testforlogin'
    fill_in 'user_email', with: 'test@co.jp'
    fill_in 'user_password', with: '123456'
    fill_in 'user_password_confirmation', with: '123456'
    click_button 'アカウント登録'

    # 新規登録画面へ遷移
    expect(page).to have_current_path('/')
    click_link '新規投稿'

    # 投稿
    expect(page).to have_current_path('/posts/new')
    fill_in 'post[content]', with: 'ログイン後に投稿が見れること確認用の投稿'
    click_button '投稿'

    # 全体タイムライン画面に投稿が表示されることを確認
    expect(page).to have_current_path('/')
    expect(page).to have_link('TestForLogin')
    expect(page).to have_content('ログイン後に投稿が見れること確認用の投稿')

    # 全体タイムライン画面に投稿が表示されることを確認
    click_button 'ログアウト'

    # ログイン画面が表示されること
    expect(page).to have_current_path('/users/sign_in')
    expect(page).to have_link('ログインせずに利用')
    expect(page).to have_link('新規アカウント登録')
    expect(page).to have_content('ユーザー名')
    expect(page).to have_content('パスワード')
    expect(page).to have_button('ログイン')

    # ログイン
    fill_in 'user_name', with: 'TestForLogin'
    fill_in 'user_password', with: '123456'
    click_button 'ログイン'

    # 全体タイムライン画面に投稿が表示されることを確認
    expect(page).to have_current_path('/')
    expect(page).to have_link('TestForLogin')
    expect(page).to have_content('ログイン後に投稿が見れること確認用の投稿')
  end
end

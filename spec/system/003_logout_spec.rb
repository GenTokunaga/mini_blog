require 'rails_helper'

RSpec.describe '003_logout_spec', type: :system do
  before do
    driven_by(:rack_test)
  end

  it 'ログアウト状態での全体タイムライン画面の妥当性確認' do
    # アカウント登録
    visit '/users/sign_up'
    fill_in 'user_name', with: 'TestForLogout'
    fill_in 'user_profile', with: 'TestForLogoutのプロフィール'
    fill_in 'user_blog_url', with: 'https://testforlogout'
    fill_in 'user_email', with: 'test@co.jp'
    fill_in 'user_password', with: '123456'
    fill_in 'user_password_confirmation', with: '123456'
    click_button 'アカウント登録'

    # 新規登録画面へ遷移
    expect(page).to have_current_path('/')
    click_link '新規投稿'

    # 投稿
    expect(page).to have_current_path('/posts/new')
    fill_in 'post[content]', with: 'ログアウト後にも投稿内容が見れることの確認用の投稿'
    click_button '投稿'

    # 全体タイムライン画面に投稿が表示されることを確認
    expect(page).to have_current_path('/')
    expect(page).to have_link('TestForLogout')
    expect(page).to have_content('ログアウト後にも投稿内容が見れることの確認用の投稿')
    expect(page).to have_content(%r{\d{4}/\d{2}/\d{2} \d{2}:\d{2}}, count: 1)
    expect(page).to have_css('.bi.bi-chat', count: 1)
    expect(page).to have_css('.bi.bi-heart', count: 1)

    # ログアウト
    click_button 'ログアウト'

    # ログイン
    expect(page).to have_current_path('/users/sign_in')
    click_link 'ログインせずに利用'

    # 全体タイムラインの妥当性確認
    expect(page).to have_current_path('/')
    expect(page).not_to have_link('プロフィール')
    expect(page).not_to have_button('ログアウト')
    expect(page).to have_link('ログイン')
    expect(page).to have_content('全体タイムライン')
    expect(page).not_to have_link('新規投稿')
    expect(page).not_to have_link('全体')
    expect(page).not_to have_link('フォロー中')
    expect(page).to have_link('TestForLogout')
    expect(page).to have_content('ログアウト後にも投稿内容が見れることの確認用の投稿')
    expect(page).to have_content(%r{\d{4}/\d{2}/\d{2} \d{2}:\d{2}}, count: 1)
    expect(page).to have_css('.bi.bi-chat', count: 1)
    expect(page).to have_css('.bi.bi-heart', count: 1)
  end
end

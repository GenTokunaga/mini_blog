require 'rails_helper'

RSpec.describe '006_like_spec', type: :system do
  before do
    driven_by(:rack_test)
  end

  it '投稿にいいねが行え、いいねユーザーの一覧が表示でき、いいねの解除ができること' do
    # アカウント登録画面の妥当性確認
    visit '/users/sign_up'

    # いいねする側のアカウントを登録
    fill_in 'user_name', with: 'LikeUser'
    fill_in 'user_email', with: 'like_user@co.jp'
    fill_in 'user_password', with: '123456'
    fill_in 'user_password_confirmation', with: '123456'
    click_button 'アカウント登録'

    # ログアウト
    expect(page).to have_current_path('/')
    click_button 'ログアウト'

    # 新規アカウント登録へ遷移
    expect(page).to have_current_path('/')
    click_link 'ログイン'
    expect(page).to have_current_path('/users/sign_in')
    click_link '新規アカウント登録'

    # いいねされる側のアカウントを登録
    expect(page).to have_current_path('/users/sign_up')
    fill_in 'user_name', with: 'LikedUser'
    fill_in 'user_email', with: 'liked_user@co.jp'
    fill_in 'user_password', with: '123456'
    fill_in 'user_password_confirmation', with: '123456'
    click_button 'アカウント登録'

    # いいねされる側のアカウントで投稿
    expect(page).to have_current_path('/')
    click_link '新規投稿'
    expect(page).to have_current_path('/posts/new')
    fill_in 'post[content]', with: 'いいねされる側の投稿'
    click_button '投稿'

    # 全体タイムライン画面に投稿が表示されることを確認
    expect(page).to have_current_path('/')
    expect(page).to have_link('LikedUser')
    expect(page).to have_content('いいねされる側の投稿')
    expect(page).to have_content(%r{\d{4}/\d{2}/\d{2} \d{2}:\d{2}}, count: 1)
    expect(page).to have_css('.bi.bi-chat', count: 1)
    within '[data-testid="like-block"]' do
      expect(page).to have_css('.bi.bi-heart', count: 1)
      expect(page).to have_content('0', count: 1)
    end

    # ログアウト
    expect(page).to have_current_path('/')
    click_button 'ログアウト'

    # いいねする側でログイン
    expect(page).to have_current_path('/')
    click_link 'ログイン'
    expect(page).to have_current_path('/users/sign_in')
    fill_in 'user_name', with: 'LikeUser'
    fill_in 'user_password', with: '123456'
    click_button 'ログイン'

    # Postを取得
    post = Post.first

    # いいねする側のアカウントで投稿に対していいねをクリック
    expect(page).to have_current_path('/')
    find("[data-testid='like-icon-#{post.id}']").click

    # 投稿のいいね数が加算され表示が変わること
    expect(page).to have_current_path('/')
    within '[data-testid="like-block"]' do
      expect(page).to have_css('.bi.bi-heart-fill', count: 1)
      expect(page).to have_content('1', count: 1)
    end

    # likeの数をクリックするとlikeしたユーザー一覧の画面に遷移すること
    find("[data-testid='like-count-#{post.id}']").click

    # いいねしたユーザーの一覧画面の妥当性確認
    expect(page).to have_current_path(%r{\A/posts/\d+/likes\z})
    expect(page).to have_content('いいねしたユーザー')
    expect(page).to have_content('LikeUser')
    expect(page).to have_link('戻る')

    # 戻るリンクをクリックし全体タイムライン画面へ
    click_link '戻る'

    # もう一度いいねをクリック
    expect(page).to have_current_path('/')
    find("[data-testid='like-icon-#{post.id}']").click

    # 投稿のいいね数が減算され表示が変わること
    expect(page).to have_current_path('/')
    within '[data-testid="like-block"]' do
      expect(page).to have_css('.bi.bi-heart', count: 1)
      expect(page).to have_content('0', count: 1)
    end
  end
end

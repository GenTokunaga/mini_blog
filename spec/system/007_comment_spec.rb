require 'rails_helper'

RSpec.describe '007_comment_spec', type: :system do
  include ActiveJob::TestHelper

  before do
    driven_by(:rack_test)
  end

  after do
    ActionMailer::Base.deliveries.clear
  end

  it '投稿にコメントが行え、メールが送信されること' do
    # アカウント登録画面の妥当性確認
    visit '/users/sign_up'

    # コメントする側のアカウントを登録
    fill_in 'user_name', with: 'CommentUser'
    fill_in 'user_email', with: 'comment_user@co.jp'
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

    # 投稿する側のアカウントを登録
    expect(page).to have_current_path('/users/sign_up')
    fill_in 'user_name', with: 'PostUser'
    fill_in 'user_email', with: 'post_user@co.jp'
    fill_in 'user_password', with: '123456'
    fill_in 'user_password_confirmation', with: '123456'
    click_button 'アカウント登録'

    # 投稿する側のアカウントで投稿
    expect(page).to have_current_path('/')
    click_link '新規投稿'
    expect(page).to have_current_path('/posts/new')
    fill_in 'post[content]', with: 'コメントされる投稿'
    click_button '投稿'

    # 全体タイムライン画面に投稿が表示されることを確認
    expect(page).to have_current_path('/')
    expect(page).to have_link('PostUser')
    expect(page).to have_content('コメントされる投稿')
    expect(page).to have_content(%r{\d{4}/\d{2}/\d{2} \d{2}:\d{2}}, count: 1)
    expect(page).to have_css('.bi.bi-chat', count: 1)
    within '[data-testid="like-block"]' do
      expect(page).to have_css('.bi.bi-heart', count: 1)
      expect(page).to have_content('0', count: 1)
    end

    # ログアウト
    expect(page).to have_current_path('/')
    click_button 'ログアウト'

    # コメントする側でログイン
    expect(page).to have_current_path('/')
    click_link 'ログイン'
    expect(page).to have_current_path('/users/sign_in')
    fill_in 'user_name', with: 'CommentUser'
    fill_in 'user_password', with: '123456'
    click_button 'ログイン'

    # Postを取得
    post = Post.first

    # コメントする側のアカウントで投稿の吹き出しアイコンをクリック
    expect(page).to have_current_path('/')
    find("[data-testid='comment-icon-#{post.id}']").click

    # コメント投稿画面に遷移すること
    expect(page).to have_current_path(%r{\A/posts/\d+/comments/new\z})
    expect(page).to have_link('プロフィール')
    expect(page).to have_button('ログアウト')
    expect(page).to have_field('comment[content]', placeholder: 'コメントを投稿')
    expect(page).to have_content('投稿内容')
    expect(page).to have_link('戻る')
    expect(page).to have_button('コメント')

    # コメントする
    fill_in 'comment[content]', with: 'コメントが行えるテスト'
    perform_enqueued_jobs do
      click_button 'コメント'
    end

    # 全体タイムライン画面にコメントが表示されることを確認
    expect(page).to have_link('PostUser')
    expect(page).to have_content('コメントされる投稿')
    expect(page).to have_link('CommentUser')
    expect(page).to have_content('コメントが行えるテスト')
    expect(page).to have_content(%r{\d{4}/\d{2}/\d{2} \d{2}:\d{2}}, count: 2)
    expect(page).to have_css('.bi.bi-chat', count: 1)
    within '[data-testid="like-block"]' do
      expect(page).to have_css('.bi.bi-heart', count: 1)
      expect(page).to have_content('0', count: 1)
    end

    # メールが送信されていること
    expect(ActionMailer::Base.deliveries.size).to eq(1)
  end
end

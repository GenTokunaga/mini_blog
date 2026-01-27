require 'rails_helper'

RSpec.describe '090_controller_varidate_spec', type: :system do
  before do
    driven_by(:rack_test)
  end

  it '投稿を空で入力した時に画面遷移しないこと' do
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
    click_link '新規投稿'

    # 空のまま投稿
    expect(page).to have_current_path('/posts/new')
    click_button '投稿'

    # ページが遷移していないこと
    expect(page).to have_current_path('/posts')
    expect(page).to have_link('プロフィール')
    expect(page).to have_button('ログアウト')
    expect(page).to have_field('post[content]', placeholder: 'いま何してる？')
    expect(page).to have_content('投稿内容')
    expect(page).to have_link('戻る')
    expect(page).to have_button('投稿')
  end

  it 'コメントを空で入力した時に画面遷移しないこと' do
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

    # 入力を行わずコメントボタンをクリック
    expect(page).to have_current_path(%r{\A/posts/\d+/comments/new\z})
    click_button 'コメント'

    # ページが遷移していないこと
    expect(page).to have_current_path(%r{\A/posts/\d+/comments\z})
    expect(page).to have_link('プロフィール')
    expect(page).to have_button('ログアウト')
    expect(page).to have_field('comment[content]', placeholder: 'コメントを投稿')
    expect(page).to have_content('投稿内容')
    expect(page).to have_link('戻る')
    expect(page).to have_button('コメント')
  end
end

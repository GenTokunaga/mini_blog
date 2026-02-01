require 'rails_helper'

RSpec.describe '001_post_spec', type: :system do
  before do
    driven_by(:rack_test)
  end

  def after_teardown
    super
    FileUtils.rm_rf(ActiveStorage::Blob.service.root)
  end

  it 'アカウント登録を行い文章のみの投稿ができること' do
    # アカウント登録画面の妥当性確認
    visit '/users/sign_up'
    expect(page).to have_link('ログイン')
    expect(page).to have_content('新規アカウント登録')
    expect(page).to have_content('ユーザー名')
    expect(page).to have_content('プロフィール')
    expect(page).to have_content('ブログURL')
    expect(page).to have_content('メールアドレス')
    expect(page).to have_content('パスワード')
    expect(page).to have_content('パスワード(確認用)')
    expect(page).to have_button('アカウント登録')

    # アカウント登録
    fill_in 'user_name', with: 'TestForLogin'
    fill_in 'user_profile', with: 'TestForLoginのプロフィール'
    fill_in 'user_blog_url', with: 'https://testforlogin'
    fill_in 'user_email', with: 'test@co.jp'
    fill_in 'user_password', with: '123456'
    fill_in 'user_password_confirmation', with: '123456'
    click_button 'アカウント登録'

    # 全体タイムライン画面の妥当性確認
    expect(page).to have_current_path('/')
    expect(page).to have_link('プロフィール')
    expect(page).to have_button('ログアウト')
    expect(page).to have_content('全体タイムライン')
    expect(page).to have_link('新規投稿')
    expect(page).to have_link('全体')
    expect(page).to have_link('フォロー中')
    expect(page).not_to have_link('TestForLogin')
    expect(page).not_to have_content('アカウント登録ができて投稿が行えるテストの投稿内容')
    expect(page).not_to have_content(%r{\d{4}/\d{2}/\d{2} \d{2}:\d{2}}, count: 1)
    expect(page).not_to have_css('.bi.bi-chat', count: 1)
    expect(page).not_to have_css('.bi.bi-heart', count: 1)

    # 新規登録画面へ遷移
    click_link '新規投稿'

    # 新規投稿画面の妥当性確認
    expect(page).to have_current_path('/posts/new')
    expect(page).to have_link('プロフィール')
    expect(page).to have_button('ログアウト')
    expect(page).to have_field('post[content]', placeholder: 'いま何してる？')
    expect(page).to have_content('投稿内容')
    expect(page).to have_content('画像')
    expect(page).to have_link('戻る')
    expect(page).to have_button('投稿')

    # 投稿
    fill_in 'post[content]', with: 'アカウント登録ができて投稿が行えるテストの投稿内容'
    click_button '投稿'

    # 全体タイムライン画面に投稿が表示されることを確認
    expect(page).to have_current_path('/')
    expect(page).to have_link('TestForLogin')
    expect(page).to have_content('アカウント登録ができて投稿が行えるテストの投稿内容')
    expect(page).to have_content(%r{\d{4}/\d{2}/\d{2} \d{2}:\d{2}}, count: 1)
    expect(page).to have_css('.bi.bi-chat', count: 1)
    expect(page).to have_css('.bi.bi-heart', count: 1)
  end

  it 'アカウント登録を行い画像を添付した投稿ができること' do
    # アカウント登録画面の妥当性確認
    visit '/users/sign_up'

    # アカウント登録
    fill_in 'user_name', with: 'TestImageUpload'
    fill_in 'user_email', with: 'test@co.jp'
    fill_in 'user_password', with: '123456'
    fill_in 'user_password_confirmation', with: '123456'
    click_button 'アカウント登録'

    # 新規登録画面へ遷移
    click_link '新規投稿'

    # 投稿
    expect(page).to have_current_path('/posts/new')
    fill_in 'post[content]', with: '画像投稿が行えるテストの投稿'
    # attach_file 'post[image]', with: Rails.root.join('spec/factories/test.png')
    # なぜか上記では要素が取得できなかったためページ内からinput[type="file"]要素を検索してファイル添付
    find('input[type="file"]', visible: :all).attach_file(Rails.root.join('spec/factories/test.png'))
    click_button '投稿'

    # Postを取得
    post = Post.first

    # 全体タイムライン画面に画像を含めた投稿が表示されることを確認
    expect(page).to have_current_path('/')
    expect(page).to have_link('TestImageUpload')
    expect(page).to have_content('画像投稿が行えるテストの投稿')
    expect(page).to have_selector("[data-testid='image-#{post.id}']")
    expect(page).to have_content(%r{\d{4}/\d{2}/\d{2} \d{2}:\d{2}}, count: 1)
    expect(page).to have_css('.bi.bi-chat', count: 1)
    expect(page).to have_css('.bi.bi-heart', count: 1)
  end
end

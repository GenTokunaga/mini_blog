require 'rails_helper'

RSpec.describe '005_follow_index_spec', type: :system do
  before do
    driven_by(:rack_test)
  end

  it 'フォローしたアカウントの投稿が表示され、フォロー解除で投稿が表示されなくなること' do
    # アカウント登録画面の妥当性確認
    visit '/users/sign_up'

    # フォローする側のアカウントを登録
    fill_in 'user_name', with: 'Follower'
    fill_in 'user_profile', with: 'Followerのプロフィール'
    fill_in 'user_blog_url', with: 'https://follower'
    fill_in 'user_email', with: 'follower@co.jp'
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

    # フォローされる側のアカウントを登録
    expect(page).to have_current_path('/users/sign_up')
    fill_in 'user_name', with: 'Followed'
    fill_in 'user_profile', with: 'Followedのプロフィール'
    fill_in 'user_blog_url', with: 'https://followed'
    fill_in 'user_email', with: 'followed@co.jp'
    fill_in 'user_password', with: '123456'
    fill_in 'user_password_confirmation', with: '123456'
    click_button 'アカウント登録'

    # フォローされる側のアカウントで投稿
    expect(page).to have_current_path('/')
    click_link '新規投稿'
    expect(page).to have_current_path('/posts/new')
    fill_in 'post[content]', with: 'フォローされる側の投稿'
    click_button '投稿'

    # 全体タイムライン画面に投稿が表示されることを確認
    expect(page).to have_current_path('/')
    expect(page).to have_link('Followed')
    expect(page).to have_content('フォローされる側の投稿')
    expect(page).to have_content(%r{\d{4}/\d{2}/\d{2} \d{2}:\d{2}}, count: 1)
    expect(page).to have_css('.bi.bi-chat', count: 1)
    expect(page).to have_css('.bi.bi-heart', count: 1)

    # ログアウト
    expect(page).to have_current_path('/')
    click_button 'ログアウト'

    # フォローする側でログイン
    expect(page).to have_current_path('/')
    click_link 'ログイン'
    expect(page).to have_current_path('/users/sign_in')
    fill_in 'user_name', with: 'Follower'
    fill_in 'user_password', with: '123456'
    click_button 'ログイン'

    # フォローする側のアカウントで投稿
    expect(page).to have_current_path('/')
    click_link '新規投稿'
    expect(page).to have_current_path('/posts/new')
    fill_in 'post[content]', with: 'フォローする側の投稿'
    click_button '投稿'

    # 全体タイムライン画面に投稿が表示されることを確認
    expect(page).to have_current_path('/')
    expect(page).to have_link('Follower')
    expect(page).to have_link('Followed')
    expect(page).to have_content('フォローする側の投稿')
    expect(page).to have_content('フォローされる側の投稿')
    expect(page).to have_content(%r{\d{4}/\d{2}/\d{2} \d{2}:\d{2}}, count: 2)
    expect(page).to have_css('.bi.bi-chat', count: 2)
    expect(page).to have_css('.bi.bi-heart', count: 2)

    # フォロー中リンクをクリック
    click_link 'フォロー中'

    # 投稿内容が表示されていないこと
    expect(page).to have_current_path('/?tab=follow')
    expect(page).not_to have_link('Followed')
    expect(page).not_to have_content('フォローされる側の投稿')
    expect(page).not_to have_css('.bi.bi-chat', count: 1)
    expect(page).not_to have_css('.bi.bi-heart', count: 1)

    # 全体リンクをクリック
    click_link '全体'

    # 投稿内容のユーザー名をクリック
    expect(page).to have_current_path('/')
    click_link 'Followed'

    # ユーザープロフィール画面からユーザーをフォロー
    expect(page).to have_current_path(%r{\A/users/\d+\z})
    click_button 'フォローする'

    # ボタンがフォロー中に変化すること
    expect(page).to have_current_path(%r{\A/users/\d+\z})
    expect(page).to have_button('フォロー中')

    # 戻るボタンをクリック
    click_link '戻る'

    # 全体タイムライン画面に投稿が2件表示されることを確認
    expect(page).to have_current_path('/')
    expect(page).to have_link('Follower')
    expect(page).to have_link('Followed')
    expect(page).to have_content('フォローする側の投稿')
    expect(page).to have_content('フォローされる側の投稿')
    expect(page).to have_content(%r{\d{4}/\d{2}/\d{2} \d{2}:\d{2}}, count: 2)
    expect(page).to have_css('.bi.bi-chat', count: 2)
    expect(page).to have_css('.bi.bi-heart', count: 2)

    # フォロー中リンクをクリック
    click_link 'フォロー中'

    # フォロー中タブ内でフォローしたユーザーの投稿のみが表示されることを確認
    expect(page).to have_current_path('/?tab=follow')
    expect(page).to have_link('Followed')
    expect(page).to have_content('フォローされる側の投稿')
    expect(page).to have_content(%r{\d{4}/\d{2}/\d{2} \d{2}:\d{2}}, count: 1)
    expect(page).to have_css('.bi.bi-chat', count: 1)
    expect(page).to have_css('.bi.bi-heart', count: 1)

    # 投稿内容のユーザー名をクリック
    click_link 'Followed'

    # フォロー中ボタンをクリックしフォロー解除
    expect(page).to have_current_path(%r{\A/users/\d+\z})
    click_button 'フォロー中'

    # ボタンがフォローするに変化することを確認
    expect(page).to have_current_path(%r{\A/users/\d+\z})
    expect(page).to have_button('フォローする')

    # 戻るボタンをクリック
    click_link '戻る'

    # 全体タイムライン画面に投稿が2件表示されることを確認
    expect(page).to have_current_path('/')
    expect(page).to have_link('Follower')
    expect(page).to have_link('Followed')
    expect(page).to have_content('フォローする側の投稿')
    expect(page).to have_content('フォローされる側の投稿')
    expect(page).to have_content(%r{\d{4}/\d{2}/\d{2} \d{2}:\d{2}}, count: 2)
    expect(page).to have_css('.bi.bi-chat', count: 2)
    expect(page).to have_css('.bi.bi-heart', count: 2)

    # フォロー中リンクをクリック
    click_link 'フォロー中'

    # フォロー解除した投稿が表示されなくなっていることを確認
    expect(page).to have_current_path('/?tab=follow')
    expect(page).not_to have_link('Followed')
    expect(page).not_to have_content('フォローされる側の投稿')
    expect(page).not_to have_content(%r{\d{4}/\d{2}/\d{2} \d{2}:\d{2}}, count: 1)
    expect(page).not_to have_css('.bi.bi-chat', count: 1)
    expect(page).not_to have_css('.bi.bi-heart', count: 1)
  end
end

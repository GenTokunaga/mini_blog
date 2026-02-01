require 'rails_helper'

RSpec.describe UserMailer, type: :mailer do
  it 'コメントメールが送られること' do
    user = FactoryBot.create(:user, name: 'MailTest', email: 'test@co.jp')
    post = FactoryBot.create(:post, user: user)
    comment = FactoryBot.create(:comment, user: user, post: post, content: 'メールテスト用コメント内容')
    mail = UserMailer.with(user: user, comment: comment).commented_email

    expect(mail.to).to eq([user.email])
    expect(mail.subject).to eq('投稿内容にコメントがされました')
    expect(mail.body.encoded).to have_content('MailTestさんの投稿にコメントがされました。')
    expect(mail.body.encoded).to have_content('コメント内容:')
    expect(mail.body.encoded).to have_content('メールテスト用コメント内容')
  end
end

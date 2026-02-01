class UserMailer < ApplicationMailer
  default from: 'donotreply@example.com'

  def commented_email
    @user = params[:user]
    @comment = params[:comment]
    mail(to: @user.email, subject: '投稿内容にコメントがされました')
  end
end

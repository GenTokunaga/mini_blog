class CommentsController < ApplicationController
  before_action :set_target_post

  def new
    @comment = Comment.new
  end

  def create
    @comment = Comment.new(post: @target_post, user: current_user, content: comment_params[:content])
    if @comment.save
      UserMailer.with(user: @target_post.user, comment: @comment).commented_email.deliver_later
      redirect_to root_path
    else
      render :new, status: :unprocessable_content
    end
  end

  private

  def set_target_post
    @target_post = Post.find(params[:post_id])
  end

  def comment_params
    params.expect(comment: %i[content])
  end
end

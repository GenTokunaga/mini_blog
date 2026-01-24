class LikesController < ApplicationController
  before_action :set_post
  before_action :set_like, only: :destroy

  def index
    @users = @post.liked_users
  end

  def create
    current_user.likes.create!(post: @post)
    redirect_to root_path
  end

  def destroy
    current_user.likes.find_by(post: @post)&.destroy
    redirect_to root_path
  end

  private

  def set_post
    @post = Post.find(params[:post_id])
  end

  def set_like
    @like = @post.likes.find(params[:id])
  end
end

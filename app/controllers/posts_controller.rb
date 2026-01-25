class PostsController < ApplicationController
  skip_before_action :authenticate_user!, only: %i[index]

  def index
    @tab = params[:tab]

    @posts =
      if @tab == 'follow' && user_signed_in?
        Post.by_following_users(current_user).preload(:user, :likes, comments: :user)
      else
        Post.preload(:user, :likes, comments: :user)
      end

    @posts = @posts.recent
  end

  def new
    @post = Post.new
  end

  def create
    @post = Post.new(user: current_user, content: post_params[:content])
    if @post.save
      redirect_to root_path
    else
      render :new, status: :unprocessable_content
    end
  end

  private

  def post_params
    params.expect(post: [:content])
  end
end

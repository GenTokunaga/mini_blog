class PostsController < ApplicationController
  skip_before_action :authenticate_user!, only: %i[index]

  def index
    @tab = params[:tab]

    @posts =
      if @tab == 'follow' && user_signed_in?
        Post.by_following_users_of(current_user).preload(:user)
      else
        Post.preload(:user)
      end

    @posts = @posts.recent
  end

  def new
    @post = Post.new
  end

  def create
    if current_user.post(post_params[:content])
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

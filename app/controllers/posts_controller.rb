class PostsController < ApplicationController
  skip_before_action :authenticate_user!, only: %i[index]

  def index
    @tab = params[:tab]

    scope = Post.with_attached_image.preload(:user, :likes, comments: :user)

    @posts =
      if @tab == 'follow' && user_signed_in?
        scope.by_following_users(current_user)
      else
        scope
      end

    @posts = @posts.recent
  end

  def new
    @post = Post.new
  end

  def create
    @post = current_user.posts.new(post_params)
    if @post.save
      redirect_to root_path
    else
      render :new, status: :unprocessable_content
    end
  end

  private

  def post_params
    params.expect(post: %i[content image])
  end
end

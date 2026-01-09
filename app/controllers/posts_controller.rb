class PostsController < ApplicationController

  def index
    if user_signed_in?
      @posts = Post.order(created_at: :desc)
      render :index
    else
      redirect_to new_user_session_path
    end
  end

  def new
    @post = Post.new
  end

  def create
    @post = current_user.posts.build(post_params)
    if @post.save
      redirect_to root_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  private
    def post_params
      params.require(:post).permit(:content)
    end

end

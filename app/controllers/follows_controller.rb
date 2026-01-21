class FollowsController < ApplicationController
  def create
    target_user = User.find(follow_params)
    if current_user.follow(target_user)
      redirect_to user_path(target_user)
    else
      render :new, status: :unprocessable_content
    end
  end

  def destroy
    target_user = User.find(follow_params)
    if current_user.unfollow(target_user)
      redirect_to user_path(target_user)
    else
      render :new, status: :unprocessable_content
    end
  end

  private

  def follow_params
    params.expect(:followed_id)
  end
end

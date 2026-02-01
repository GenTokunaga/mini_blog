class FollowsController < ApplicationController
  before_action :set_target_user

  def create
    current_user.follow(@target_user)
    redirect_to user_path(@target_user)
  end

  def destroy
    current_user.unfollow(@target_user)
    redirect_to user_path(@target_user)
  end

  private

  def set_target_user
    @target_user = User.find(params[:followed_id])
  end
end

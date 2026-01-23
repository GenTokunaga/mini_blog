class LikesController < ApplicationController
  def create
  end

  def destroy
  end

  private

  def like_params
    params.expect(:user_id, :post_id)
  end
end

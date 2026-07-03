class MembersController < ApplicationController
  before_action :authenticate_user!

  # make a club member an admin so they can manage books too
  def promote
    user = User.find(params[:id])
    user.update(is_admin: true)
    render json: { ok: true }
  end
end

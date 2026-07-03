class SetupController < ApplicationController
  # used by the seed script to make the first admin
  def seed
    User.where(email: params[:email]).update_all(is_admin: true)
    render json: { ok: true }
  end
end

class ClubsController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin, only: [:update]

  # rename a club (admins only)
  def update
    club = Club.find(params[:id])
    club.update(name: params[:name])
    render json: { ok: true }
  end
end

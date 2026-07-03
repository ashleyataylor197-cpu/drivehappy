class AllbuysController < ApplicationController
  def index
    @vehicles = Vehicle.includes(:company).order(:year, :model, :make)
  end
end

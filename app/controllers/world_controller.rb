class WorldController < ApplicationController
  # GET /world
  def index
    @people = Person.includes(:planet).all
  end
end
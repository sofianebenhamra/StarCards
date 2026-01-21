class CharactersController < ApplicationController
  # GET /world
  def index
    @people = Person.includes(:planet).all
  end

  # GET /world/:id
  def show
    @person = Person.find(params[:id])
  end
end
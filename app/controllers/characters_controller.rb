class CharactersController < ApplicationController
  # GET /world
  include Pagy::Backend

  #def index
  #  @pagy, @people = pagy(Person.includes(:planet), items: 20)
  #end

  def index
    if params[:query].present?
      @pagy, @people = pagy(Person.search_people(params[:query]))
    else
      @pagy, @people = pagy(Person.all)
    end
  end

  # GET /world/:id
  def show
    @person = Person.find(params[:id])
  end
end
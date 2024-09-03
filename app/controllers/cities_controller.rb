class CitiesController < ApplicationController
  def index
    @pagy, @cities = pagy(City.where("name LIKE ?", "%#{params[:query]}%")
                              .order(:name)
                          )

    respond_to do |format|
      format.json { render json: { results: @cities.map { |city| { id: city.id, text: "#{city.name}, #{city.state.acronym}" } } } }
    end
  end
end

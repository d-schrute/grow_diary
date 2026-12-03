class PlantsController < ApplicationController
  def index
    @plants = Plant.all
  end

  def show
    @plant = Plant.find(params[:id])
  end

  def new
    @plant = Plant.new
  end

  def create
    @plant = Plant.new(plant_params)

    if @plant.save
      redirect_to plants_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

    def plant_params
      params.require(:plant).permit(:name, :strain, :planted_on, :flowering_started_on, :harvested_on)
    end
end

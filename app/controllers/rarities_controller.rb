class RaritiesController < ApplicationController
  def index
    @rarities = Rarity.all.order(:stars)
  end

  def show
    @rarity = Rarity.find(params[:id])
    @servants = @rarity.servants.order(:collection_no).page(params[:page])
  end
end

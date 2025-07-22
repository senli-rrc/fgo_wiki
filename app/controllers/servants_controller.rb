class ServantsController < ApplicationController
  def index
    @servants = Servant.order(:collection_no).page(params[:page])
  end

  def show
    @servant = Servant.find(params[:id])
  end
end

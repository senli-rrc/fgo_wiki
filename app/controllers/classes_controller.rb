class ClassesController < ApplicationController
  def index
    @classes = ServantClass.all.order(:id)
  end

  def show
    @class = ServantClass.find(params[:id])
    @servants = @class.servants.order(:collection_no).page(params[:page])
  end
end

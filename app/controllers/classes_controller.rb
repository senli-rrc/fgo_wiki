class ClassesController < ApplicationController
  def index
    @classes = Class.all.order(:id)
  end

  def show
    @class = Class.find(params[:id])
    @servants = @class.servants.order(:collection_no).page(params[:page])
  end
end

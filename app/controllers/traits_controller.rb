class TraitsController < ApplicationController
  def index
    @traits = Trait.all.order(:id).page(params[:page])
  end

  def show
    @trait = Trait.find(params[:id])
    @servants = @trait.servants.order(:collection_no).page(params[:page])
  end
end

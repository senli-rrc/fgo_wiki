class ServantsController < ApplicationController
  def index
    @servants = Servant.includes(:servant_class, :servant_rarity).order(:collection_no).page(params[:page])
  end

  def show
    @servant = Servant.includes(:servant_class, :servant_rarity, :traits).find(params[:id])
  end

  def search
    @servants = Servant.includes(:servant_class, :servant_rarity, :traits)

    if params[:query].present?
      @servants = @servants.where("LOWER(servants.name) LIKE LOWER(?) OR LOWER(servants.original_name) LIKE LOWER(?)", "%#{params[:query]}%", "%#{params[:query]}%")
    end

    if params[:trait].present?
      @servants = @servants.joins(:traits).where(traits: { id: params[:trait] })
    end

    @servants = @servants.order(:collection_no).page(params[:page])
    @selected_trait = Trait.find(params[:trait]) if params[:trait].present?

    render :index
  end
end

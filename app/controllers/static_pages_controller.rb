class StaticPagesController < ApplicationController
  def index
    @collection = ""
  end

  def collection_search
    client = Pexels::Client.new(ENV["pexel_api_kei"])
    @collection = client.collections[collection_params[:collectionID]].media
    p @collection
  end

  def collection_params
    params.require(:collection).permit(:collectionID)
  end
end

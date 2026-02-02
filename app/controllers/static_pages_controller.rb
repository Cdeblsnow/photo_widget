class StaticPagesController < ApplicationController
  def index
    if params[:id_load].present?
      client = Pexels::Client.new(ENV["pexel_api_kei"])
      @pictures = client.collections[params[:id_load]].media
    else
      @pictures = []
    end
  end

  def collection_search
    id = collection_params[:collectionID]

    redirect_to root_path(id_load: id)
    # set the id of the pexel collection in the url after page reload
  end

  def collection_params
    params.require(:collection).permit(:collectionID)
  end
end

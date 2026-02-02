class StaticPagesController < ApplicationController
  def index
    @pictures = []
  end

  def collection_search
    client = Pexels::Client.new(ENV["pexel_api_kei"])
    @pictures = client.collections[collection_params[:collectionID]].media
    render :index
    # redirect_to makes a new request to the browser, instance var is lose in this case
    # render just use a view to display data, instance var is not lose
  end

  def collection_params
    params.require(:collection).permit(:collectionID)
  end
end

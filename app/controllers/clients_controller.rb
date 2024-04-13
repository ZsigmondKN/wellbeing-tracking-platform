class ClientsController < ApplicationController
  before_action :set_clients, only: %i[ edit update destroy ]

  def index
    @clients = Client.all
  end

  def show
    @client = Client.find(params[:id])
  end

  def new
    @client = Client.new
  end

  def edit
  end
      
  def create
    client_params = params.require(:client).permit(:company_name)
    @client = Client.new(client_params)
  
    if @client.save
      redirect_to @client, notice: 'Client was created.'
    else
      render :new
    end
  end

  def update
    if @client.update(client_params)
      redirect_to client_path, notice: "Client was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # def destroy
  #   @category.destroy
  #   redirect_to categories_url, notice: "Product was successfully destroyed.", status: :see_other
  # end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_clients
      @client = Client.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def client_params
      params.require(:client).permit(:company_name)
    end  
end

class ClientsController < ApplicationController
  before_action :set_clients, only: %i[ edit update destroy ]

  def index
    @clients = Client.all
  end

  def show
    @client = Client.find(params[:id])
    @manager = User.find_by(company_code: @client.company_code, role: 1)
    unless @client
      redirect_to clients_path, alert: "Client doesn't exist."
    end
  end

  def new
    @client = Client.new
    @client.build_user  
  end

  def edit
  end
      
  def create
    @client = Client.new(client_params)
    @manager = User.find_by(company_code: @client.company_code, role: 2)
  
    if @client.valid?
      @client.save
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

  def destroy
    @client.destroy
    redirect_to clients_path, notice: "Client was successfully deleted.", status: :see_other
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_clients
      @client = Client.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def client_params
      params.require(:client).permit(:company_name, :company_code, user_attributes: [:id, :email, :password])
    end  
end
